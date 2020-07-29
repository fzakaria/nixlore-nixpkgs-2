From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quisk: init at 4.1.72
Date: Wed, 29 Jul 2020 08:49:41 +0000
Message-ID: <93833.rc462141552@nixpkgs.nixlore.dev>
In-Reply-To: <93833.patch.f116aa46665e@nixpkgs.nixlore.dev>
References: <93833@nixpkgs.nixlore.dev> <93833.patch.f116aa46665e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93833#discussion_r462141552
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9175,4 +9175,10 @@
>      github = "deifactor";
>      githubId = 30192992;
>    };
> +  pulsation = {

IIRC, adding yourself as a maintainer is preferred to be a separate commit.

Something like, `maintainers: add pulsation`. Then apply the quisk commit.
