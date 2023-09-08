From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Fri, 08 Sep 2023 18:23:30 +0000
Message-ID: <253561.rc1320204062@nixpkgs.nixlore.dev>
In-Reply-To: <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1320204062
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    mv $out/bin/JUCE-${finalAttrs.version}/* $out/bin
> +    rmdir $out/bin/JUCE-${finalAttrs.version}
> +    rm -rf $out/include
> +    rm -rf $out/lib
> +  '';
> +
> +  meta = with lib; {
> +    description = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";

Looks like it should be placed in `longDescription`.
