From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-terraforming: init at 0.8.5
Date: Fri, 16 Sep 2022 19:56:10 +0000
Message-ID: <191522.rc973343615@nixpkgs.nixlore.dev>
In-Reply-To: <191522.patch.fbbdf71922b7@nixpkgs.nixlore.dev>
References: <191522@nixpkgs.nixlore.dev> <191522.patch.fbbdf71922b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191522#discussion_r973343615
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cf-terraforming/default.nix b/pkgs/tools/misc/cf-terraforming/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "cloudflare";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1h0apmcddz1c32rlnjs81fjwpxpkz9n2zalwmk05frrgd8zdbixs";
> +  };
> +
> +  vendorSha256 = "sha256-a/gUxW4/Kv1BuhXpwibb6u7gO8lBo250ark1kwMLToo=";
> +

```suggestion
  ldflags = [ "-X github.com/cloudflare/cf-terraforming/internal/app/cf-terraforming/cmd.versionString=${version}" ];

```
