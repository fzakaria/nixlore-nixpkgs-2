From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayrbar: Init at 0.3.4
Date: Fri, 27 Jan 2023 03:26:18 +0000
Message-ID: <212877.rc1088555194@nixpkgs.nixlore.dev>
In-Reply-To: <212877.patch.6f15885434d1@nixpkgs.nixlore.dev>
References: <212877@nixpkgs.nixlore.dev> <212877.patch.6f15885434d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212877#discussion_r1088555194
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayrbar/default.nix b/pkgs/tools/wayland/swayrbar/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildAndTestSubdir = pname;
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  meta = with lib; {
> +    description = "swayrbar is a status command for sway's swaybar implementing the swaybar-protocol(7).";

```suggestion
    description = "Status command for sway's swaybar implementing the swaybar-protocol";
```

Last checkbox unchecked.
