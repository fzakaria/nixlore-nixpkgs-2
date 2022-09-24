From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-ninja: init at 0.2.0.1
Date: Sat, 24 Sep 2022 11:44:20 +0000
Message-ID: <192643.rc979231269@nixpkgs.nixlore.dev>
In-Reply-To: <192643.rc979059873@nixpkgs.nixlore.dev>
References: <192643@nixpkgs.nixlore.dev> <192643.rc979059873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192643#discussion_r979231269
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xdg-ninja/default.nix b/pkgs/tools/misc/xdg-ninja/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    wrapProgram "$out/bin/xdg-ninja" \
> +      --prefix PATH : "${lib.makeBinPath [ glow jq ]}"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A shell script which checks your $HOME for unwanted files and directories.";

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
> Don’t include a period at the end.

```suggestion
    description = "A shell script which checks your $HOME for unwanted files and directories";
```
