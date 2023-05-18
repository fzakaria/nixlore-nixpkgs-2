From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 21:09:15 +0000
Message-ID: <232699.rc1198306551@nixpkgs.nixlore.dev>
In-Reply-To: <232699.rc1198292155@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.rc1198292155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198306551
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib;
> +    {
> +      description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +      homepage = "https://github.com/facebookincubator/reindeer";
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ nickgerace ];
> +    };

Ah looks like my editor added it back. Going to double check now.
