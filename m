From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.pygls: 0.13.0 -> 1.0.0
Date: Thu, 19 Jan 2023 12:35:32 +0000
Message-ID: <204457.c1396910886@nixpkgs.nixlore.dev>
In-Reply-To: <204457@nixpkgs.nixlore.dev>
References: <204457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204457#issuecomment-1396910886
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another option:

4. Update `cmake-language-server` to `master`. This makes it compatible with the new pygls version and also python-3.11.

This is what I did in my attempt to complete this PR and fix all `nixpkgs-review` failures: [master...B4dM4n:nixpkgs:pygls-update](https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:nixpkgs:pygls-update)

I could't try the `cmake-language-server` yet, but all tests are passing.

I did test the `vscode-extensions.ms-python.python` extension with the update and it's working fine.

Until a new `cmake-language-server` release is made, I think we should prefer either option 3 or 4, to move forward and keep the latest python updates.
