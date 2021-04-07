From: "GregorySchwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Wed, 07 Apr 2021 16:55:00 +0000
Message-ID: <118610.rc608830690@nixpkgs.nixlore.dev>
In-Reply-To: <118610.rc607714290@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.rc607714290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r608830690
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macs2/default.nix b/pkgs/applications/science/biology/macs2/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +python3.pkgs.buildPythonPackage rec {
> +    pname = "macs2";
> +    version = "2.2.6";
> +
> +    src = fetchurl {
> +      url = "https://files.pythonhosted.org/packages/21/0f/972b44c84d85e37d816beae88aa5ddad606bd757630d77dc2f558900a6ce/MACS2-2.2.6.tar.gz";
> +      sha256 = "ca9e43f8cf15312ace9afa0a9bf67e8072227376235b7b0f18dd2dcac17dea42";
> +    };

Done.
