From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sat, 27 Nov 2021 22:42:10 +0000
Message-ID: <147625.c980801537@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-980801537
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also https://github.com/NixOS/nixpkgs/pull/146798 https://github.com/NixOS/nixpkgs/runs/4275079944?check_suite_focus=true 
Note that this also affects PRs that are open at the same time as the ratelimit is global. There were complaints about that in the Matrix https://app.element.io/#/room/#infra:nixos.org channel afterwards. The other PR I linked was supposed to circumvent that with the [skip ci] but unfortunately that didn't work.
