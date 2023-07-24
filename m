From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 23:14:29 +0000
Message-ID: <245250.rc1272844983@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272820735@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272820735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272844983
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +          for all available options.
> +        '';
> +      };
> +    };
> +  };
> +in
> +{
> +  options.image = {

So, what about  `options.image.repart`? That leaves plenty of space for other backends and my current abstraction is leaky anyways already because it exposes `repartConfig`.

Yeah, you're right, let's keep this specific instead of generic for now.
