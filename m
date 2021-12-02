From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 02 Dec 2021 16:32:11 +0000
Message-ID: <147408.rc761267367@nixpkgs.nixlore.dev>
In-Reply-To: <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.patch.be6076c8bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r761267367
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      collection from anywhere using a web interface or the subsonic API!
> +      Written in C++, it has a low memory footprint and even comes with a
> +      recommendation engine.
> +    '';
> +    homepage = https://github.com/epoupon/lms;
> +    downloadPage = "https://github.com/epoupon/lms";
> +    maintainers = with maintainers; [ arthur ];
> +    license = licenses.gpl3;

`gpl3` was deprecated a little while ago: please choose `gpl3Plus` or `gpl3Only`.
