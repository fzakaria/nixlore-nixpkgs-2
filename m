From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Wed, 12 Aug 2020 15:59:26 +0000
Message-ID: <95210.rc469369470@nixpkgs.nixlore.dev>
In-Reply-To: <95210.rc469046572@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev> <95210.rc469046572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#discussion_r469369470
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/replacement/default.nix b/pkgs/development/tools/misc/replacement/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pytest, sh
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "replacement";
> +  version = "0.4.4";
> +
> +  disabled = !isPy3k;

Ok.

I've flattened all changes and force-pushed; I've added `Co-Authored-By: Doron Behar <doron.behar@gmail.com>` to the commit unless you'd rather not have it on there.

Thanks again for review and help improving this
