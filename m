From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Tue, 19 Oct 2021 12:29:26 +0000
Message-ID: <142123.rc731812370@nixpkgs.nixlore.dev>
In-Reply-To: <142123.rc731335205@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.rc731335205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731812370
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installFlags = "DESTDIR=${placeholder "out"}";
> +
> +  postPatch = ''
> +    substituteAllInPlace uwufetch.c
> +  '';

my bad, I don't think that's possible
