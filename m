From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwufetch: init at 1.7
Date: Tue, 19 Oct 2021 07:09:00 +0000
Message-ID: <142123.rc731556705@nixpkgs.nixlore.dev>
In-Reply-To: <142123.rc731335205@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev> <142123.rc731335205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123#discussion_r731556705
X-GitHub-Login: bbjubjub2494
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

How do I obtain the `outPath` of the uwufetch derivation from there?
