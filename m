From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dell-command-configure: init at 4.8.0-494
Date: Thu, 12 Oct 2023 23:17:07 +0000
Message-ID: <260715.rc1357539156@nixpkgs.nixlore.dev>
In-Reply-To: <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
References: <260715@nixpkgs.nixlore.dev> <260715.patch.4f5476d4da80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260715#discussion_r1357539156
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dell-command-configure/default.nix b/pkgs/tools/system/dell-command-configure/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    pname = "dell-command-configure-unpacked";
> +
> +    src = fetchurl {
> +      url =
> +        "https://dl.dell.com/FOLDER08911312M/1/command-configure_${version}.ubuntu20_amd64.tar.gz";
> +      # The CDN blocks the Curl user-agent, so set to blank instead.
> +      curlOpts = ''-A=""'';
> +      sha256 = "sha256-l5oHgDkFBF6llNsHufTmuDzjkhGmXHYXlOJ4hvZfRoE=";

```suggestion
      hash = "sha256-l5oHgDkFBF6llNsHufTmuDzjkhGmXHYXlOJ4hvZfRoE=";
```
