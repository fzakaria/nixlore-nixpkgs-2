From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 13:33:41 +0000
Message-ID: <137838.rc709191735@nixpkgs.nixlore.dev>
In-Reply-To: <137838.rc709158046@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.rc709158046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709191735
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace glanceclient/tests/unit/v1/test_shell.py \
> +      --replace "/bin/echo" "${coreutils}/bin/echo"
> +  '';
> +
> +  buildNativeInputs = [
> +    pbr

Done.
