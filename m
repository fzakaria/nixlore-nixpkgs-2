From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Sat, 13 Nov 2021 01:21:46 +0000
Message-ID: <132420.rc748662343@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r748662343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = ''
> +    udev rules for UHK keyboards
> +    from https://ultimatehackingkeyboard.com.
> +    '';

```suggestion
    description = "udev rules for UHK keyboards from https://ultimatehackingkeyboard.com";
```
