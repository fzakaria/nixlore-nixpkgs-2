From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 11:22:16 +0000
Message-ID: <119281.rc612357214@nixpkgs.nixlore.dev>
In-Reply-To: <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev> <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#discussion_r612357214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A browser and wallet for LBRY, the decentralized, user-controlled content marketplace.";
> +    longDescription = ''
> +      The LBRY app is a graphical browser for the decentralized content marketplace provided by the LBRY protocol. It is essentially the lbry daemon bundled with a UI using Electron.

```suggestion
      The LBRY app is a graphical browser for the decentralized content marketplace provided by the LBRY protocol.
      It is essentially the lbry daemon bundled with a UI using Electron.
```
