From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Tue, 03 Aug 2021 15:51:36 +0000
Message-ID: <132420.rc681889822@nixpkgs.nixlore.dev>
In-Reply-To: <132420.rc681682780@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.rc681682780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681889822
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    description = ''
> +    udev rules for UHK keyboards
> +    from https://ultimatehackingkeyboard.com.
> +    Users must be in the input group. E.g. \n
> +    users.extraGroups.input.members = [ "userName" ];\n
> +    '';
> +    inherit (uhk-agent.meta) license;
> +    maintainers = [ lib.maintainers.lourkeur ];

Apology accepted! I wasn't sure how to react at first but I figured it was probably a copy/paste. It's no big deal.
