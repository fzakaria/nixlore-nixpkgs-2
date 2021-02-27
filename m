From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 0.3.0 -> 0.4.0
Date: Sat, 27 Feb 2021 00:48:33 +0000
Message-ID: <114520.rc584003566@nixpkgs.nixlore.dev>
In-Reply-To: <114520.patch.09caeaeb3d93@nixpkgs.nixlore.dev>
References: <114520@nixpkgs.nixlore.dev> <114520.patch.09caeaeb3d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114520#discussion_r584003566
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/alass/default.nix b/pkgs/applications/video/alass/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  postInstall = ''
> +    wrapProgram "$out/bin/alass-cli" --prefix PATH : "${ffmpeg}/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Automatic Language-Agnostic Subtitle Synchronization";
> +    homepage = "https://github.com/kaegi/alass";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
