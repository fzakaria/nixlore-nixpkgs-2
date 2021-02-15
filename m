From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: 0.4 -> 0.6
Date: Mon, 15 Feb 2021 09:30:37 +0000
Message-ID: <112895.rc576051359@nixpkgs.nixlore.dev>
In-Reply-To: <112895.rc575574385@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev> <112895.rc575574385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895#discussion_r576051359
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +
>    meta = with lib; {
> -    description = "Print license based on selection and user options";
> +    description = "Print license based on selection and user options.";

done
