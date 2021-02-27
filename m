From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 0.3.0 -> 0.4.0
Date: Sat, 27 Feb 2021 12:32:52 +0000
Message-ID: <114520.rc584115876@nixpkgs.nixlore.dev>
In-Reply-To: <114520.rc584003566@nixpkgs.nixlore.dev>
References: <114520@nixpkgs.nixlore.dev> <114520.rc584003566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114520#discussion_r584115876
X-GitHub-Login: erictapen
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

Thanks! I already knew about the distinction between Only and Plus. Now I know how to recognise it :)
