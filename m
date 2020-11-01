From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Sun, 01 Nov 2020 10:26:11 +0000
Message-ID: <102306.rc515603791@nixpkgs.nixlore.dev>
In-Reply-To: <102306.rc515586589@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.rc515586589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r515603791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CalendarStore/default.nix b/pkgs/development/python-modules/pyobjc-framework-CalendarStore/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    substituteInPlace pyobjc_setup.py \
> +      --replace 'os.path.basename(data)[6:-4]' '"${darwin.apple_sdk.sdk.version}"'
> +  '';
> +
> +  buildInputs = [
> +  ] ++ (with darwin; [
> +  ] ++ (with apple_sdk.frameworks;[
> +  ]));

I can try to remove them and I think I never use the first one anyway.
