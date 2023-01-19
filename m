From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: init at 1.11.1
Date: Thu, 19 Jan 2023 19:15:00 +0000
Message-ID: <211508.rc1081710274@nixpkgs.nixlore.dev>
In-Reply-To: <211508.rc1081703316@nixpkgs.nixlore.dev>
References: <211508@nixpkgs.nixlore.dev> <211508.rc1081703316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211508#discussion_r1081710274
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pureref/default.nix b/pkgs/applications/graphics/pureref/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Reference Image Viewer";
> +    homepage = "https://www.pureref.com";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ elnudev ];
> +    platforms = platforms.linux;

Oops, fixed that.
