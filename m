From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Tue, 24 Nov 2020 20:23:10 +0000
Message-ID: <101976.rc529855495@nixpkgs.nixlore.dev>
In-Reply-To: <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev> <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#discussion_r529855495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pcb2gcode/default.nix b/pkgs/tools/misc/pcb2gcode/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    longDescription = ''
> +      pcb2gcode is a command-line software for the isolation, routing and drilling of PCBs.
> +      It takes Gerber files as input and it outputs gcode files, suitable for the milling of PCBs.
> +      It also includes an Autoleveller, useful for the automatic dynamic calibration of the milling depth.
> +    '';
> +    homepage = "https://github.com/pcb2gcode/pcb2gcode";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.kritnich ];

```suggestion
    maintainers = with maintainers; [ kritnich ];
```
