From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Mon, 06 Jun 2022 19:07:58 +0000
Message-ID: <176331.rc890456023@nixpkgs.nixlore.dev>
In-Reply-To: <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890456023
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/anime-dl/anime-downloader";
> +    description = "A simple but powerful anime downloader and streamer";
> +    license = licenses.unlicense;
> +    platforms = [ "x86_64-linux" ];

same remark as for other pacakges.
