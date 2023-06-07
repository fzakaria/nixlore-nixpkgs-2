From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] python3Packages.oauthlib: add some key reverse dependencies to `passthru.tests`
Date: Wed, 07 Jun 2023 22:15:10 +0000
Message-ID: <236536.c1581585234@nixpkgs.nixlore.dev>
In-Reply-To: <236536@nixpkgs.nixlore.dev>
References: <236536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236536#issuecomment-1581585234
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3.pkgs.oauthlib.tests
@ofborg build python311.pkgs.oauthlib.tests
