From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-typeracer: init at 2.0.2
Date: Wed, 29 Jul 2020 09:15:19 +0000
Message-ID: <93697.rc462157312@nixpkgs.nixlore.dev>
In-Reply-To: <93697.patch.f3f65a58b164@nixpkgs.nixlore.dev>
References: <93697@nixpkgs.nixlore.dev> <93697.patch.f3f65a58b164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93697#discussion_r462157312
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8845,6 +8845,12 @@
>      githubId = 1322201;
>      name = "Yochai";
>    };
> +  yoctocell = {

IIRC, adding yourself as a maintainer is preferred to be a separate commit.

Something like, `maintainers: add yoctocell`. Then apply the terminal-typeracer commit.
