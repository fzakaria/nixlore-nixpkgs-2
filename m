From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Tue, 03 Aug 2021 11:54:16 +0000
Message-ID: <132420.rc681687631@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681687631
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = ''
> +    udev rules for UHK keyboards
> +    from https://ultimatehackingkeyboard.com.
> +    Users must be in the input group. E.g. \n
> +    users.extraGroups.input.members = [ "userName" ];\n

```suggestion
```
I don't think that's the right place to put it. It also doesn't need to explain how to configure groups. (besides, extraGroups has been renamed to groups and some administrators such as myself prefer `users.users.<name>.extraGroups`)
