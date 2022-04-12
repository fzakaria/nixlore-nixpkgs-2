From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Tue, 12 Apr 2022 22:22:45 +0000
Message-ID: <168414.rc848917917@nixpkgs.nixlore.dev>
In-Reply-To: <168414.rc848907398@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev> <168414.rc848907398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#discussion_r848917917
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/community.nix b/pkgs/tools/networking/burpsuite/community.nix
> @@ -0,0 +1,49 @@
> [...]
> +      exploiting security vulnerabilities.
> +    '';
> +    homepage = "https://portswigger.net/burp/";
> +    downloadPage = "https://portswigger.net/burp/freedownload";
> +    license = licenses.unfree;
> +    platforms = openjdk.meta.platforms;
> +    hydraPlatforms = [];
> +    maintainers = with maintainers; [ madonius ];

Done.
