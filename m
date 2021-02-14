From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py65: init at 1.1.0
Date: Sun, 14 Feb 2021 20:16:58 +0000
Message-ID: <113114.rc575858828@nixpkgs.nixlore.dev>
In-Reply-To: <113114.rc575839225@nixpkgs.nixlore.dev>
References: <113114@nixpkgs.nixlore.dev> <113114.rc575839225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113114#discussion_r575858828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/py65/default.nix b/pkgs/misc/emulators/py65/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      Py65 includes a program called Py65Mon that functions as a machine
> +      language monitor. This kind of program is sometimes also called a
> +      debugger. Py65Mon provides a command line with many convenient commands
> +      for interacting with the simulated 6502-based system.
> +    '';
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; all;

It is set by buildPythonApplication to the platforms python supports which are smaller than all.
