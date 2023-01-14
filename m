From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscclip: init at 0.4.1
Date: Sat, 14 Jan 2023 01:11:58 +0000
Message-ID: <202587.rc1070186623@nixpkgs.nixlore.dev>
In-Reply-To: <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
References: <202587@nixpkgs.nixlore.dev> <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202587#discussion_r1070186623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oscclip/default.nix b/pkgs/tools/misc/oscclip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "A program that allows to copy/paste from a terminal using osc-52 control sequences.";
> +    longDescription = ''
> +      oscclip provides two commands: osc-copy and osc-paste. These commands allow to interact with the clipboard through the terminal directly.
> +      This means that they work through ssh sessions for example (given that the terminal supports osc-52 sequences).
> +    '';
> +
> +    homepage = "https://github.com/rumpelsepp/oscclip";
> +

```suggestion
    homepage = "https://github.com/rumpelsepp/oscclip";
```
