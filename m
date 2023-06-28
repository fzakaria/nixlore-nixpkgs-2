From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpy: run tests correct so that actually fail the build
Date: Wed, 28 Jun 2023 21:30:51 +0000
Message-ID: <240409.c1612135177@nixpkgs.nixlore.dev>
In-Reply-To: <240409@nixpkgs.nixlore.dev>
References: <240409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240409#issuecomment-1612135177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drafted, because we obviously cannot leave numpy in a failing state.

Those tests seem to be broken/unable to run in the sandbox. I just removed the file and now python3.pkgs.nump build successful.
