From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vscode-extensions.b4dm4n.nixpkgs-fmt init at 0.0.1
Date: Thu, 26 Nov 2020 22:19:14 +0000
Message-ID: <95227.rc531239819@nixpkgs.nixlore.dev>
In-Reply-To: <95227@nixpkgs.nixlore.dev>
References: <95227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95227#discussion_r531239819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix b/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = $s' \
> +      --arg s "${nixpkgs-fmt}/bin/nixpkgs-fmt" \
> +      package.json >package.json.new
> +    mv package.json.new package.json
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Format nix files with nixpkgs-fmt";

please add homepage
