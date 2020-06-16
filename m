From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 19:10:18 +0000
Message-ID: <90624.rc441081672@nixpkgs.nixlore.dev>
In-Reply-To: <90624.rc441028239@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.rc441028239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441081672
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "Photoelectronic microtonal/spectral musical instrument";
> +    homepage = "https://warmplace.ru/soft/ans/";
> +    license = licenses.free;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jacg ];
> +  };
> +
> +  nativeBuildInputs = [

I really struggle to find the information I need about details of how things work in nix. Thanks for all the links. This one in particular I'll have to read carefully when I have some time.
