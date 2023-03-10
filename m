From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Fri, 10 Mar 2023 17:41:32 +0000
Message-ID: <219395.rc1132668288@nixpkgs.nixlore.dev>
In-Reply-To: <219395.rc1132655498@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev> <219395.rc1132655498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395#discussion_r1132668288
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "{sri}";
> +  }};''')
> +
> +# Write the final expression
> +nix_expr = f'''{{{'  '.join(channel_strs)}
> +}}'''
> +with open('default.nix', 'w') as f:
> +  f.write(nix_expr)

Indentation is not perfect yet. Would be great if someone who knows more Python than me could look at that
