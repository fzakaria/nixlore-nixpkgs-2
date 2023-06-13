From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Tue, 13 Jun 2023 21:35:37 +0000
Message-ID: <237626.rc1228719756@nixpkgs.nixlore.dev>
In-Reply-To: <237626.r1478069371@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev> <237626.r1478069371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#discussion_r1228719756
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/1_18.nix b/pkgs/tools/misc/etcher/1_18.nix
> @@ -0,0 +1,82 @@
> [...]
> +    "x86_64-linux" = "e59563b5424a36bfbc6095466da219228eff6d9e";
> +  }."${system}" or throwSystem;
> +
> +  arch = {
> +    "x86_64-linux" = "amd64";
> +  }."${system}" or throwSystem;
> +
> +in

Since only one platform remains now, this can also be inlined in `src` below.
