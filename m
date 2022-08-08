From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: update to 1.8.0, python3Packages.django-q: add gador as maintainer, switch to GitHub
Date: Mon, 08 Aug 2022 23:30:01 +0000
Message-ID: <185669.c1208723016@nixpkgs.nixlore.dev>
In-Reply-To: <185669@nixpkgs.nixlore.dev>
References: <185669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185669#issuecomment-1208723016
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we'll have to disable the `django-q` tests on darwin - they fail and also have the quirk that because `postCheck` doesn't run, the zombie redis is left running and the build never terminates. This isn't a problem on linux.
