From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 1.10.3 -> 1.11.1
Date: Tue, 04 Jan 2022 20:24:31 +0000
Message-ID: <153508.rc778365395@nixpkgs.nixlore.dev>
In-Reply-To: <153508.patch.eaff5241bf09@nixpkgs.nixlore.dev>
References: <153508@nixpkgs.nixlore.dev> <153508.patch.eaff5241bf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153508#discussion_r778365395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11617,6 +11617,12 @@
> [...]
>      name = "Andy Tockman";
>    };
> +  techknowlogick = {
> +    email = "techknowlogick@gitea.io";
> +    github = "techknowlogick";
> +    githubId = 164197;
> +    name = "techknowlogick";
> +  };

Please split this into a separate commit in the same PR, so that if the consul commit has to be reverted for some reason, you stay in this list.
