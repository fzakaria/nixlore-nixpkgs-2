From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 09 Sep 2021 13:06:20 +0000
Message-ID: <135789.rc705312222@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r705312222
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix b/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix
> @@ -0,0 +1,28 @@
> [...]
> +    You have two known options to get this file:
> +    - Download the deb file from the NetAcad website: http://www.netacad.com/
> +      - You should download the exact same version (${version}) used in this package if it's not the exact version it will not pass.
> +      - With the deb file you can import it to the nix store using the following command:
> +
> +      nix-store --add-fixed sha256 ${filename}
> +
> +    - Download from Internet Archive: It works for direct downloads but the problem is that it's slow to download even on fast Internet. You can download directly using the following command:

Internet Archive is not the official means of getting this software. I suggest you remove it.
