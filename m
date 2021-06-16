From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagination: init at 3.6
Date: Wed, 16 Jun 2021 04:35:50 +0000
Message-ID: <126728.rc652342985@nixpkgs.nixlore.dev>
In-Reply-To: <126728.rc650575414@nixpkgs.nixlore.dev>
References: <126728@nixpkgs.nixlore.dev> <126728.rc650575414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126728#discussion_r652342985
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/imagination/default.nix b/pkgs/applications/video/imagination/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +       --prefix PATH : "${lib.makeBinPath [ ffmpeg-full sox ]}"
> +    )
> +  '';
> +
> +  meta = with lib; {
> +    description = "Lightweight and simple DVD slide show maker";
> +    homepage = "http://imagination.sourceforge.net";
> +    license = licenses.gpl3Only;

Heh, well I emailed the maintainer and got a nice reply back where he said, "I think it's GPL3 but don't worry, do whatever you want with the code, it's always open source!"
