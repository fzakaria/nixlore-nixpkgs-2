From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formiko: init at 1.4.3
Date: Wed, 17 Feb 2021 14:14:32 +0000
Message-ID: <113141.rc577643821@nixpkgs.nixlore.dev>
In-Reply-To: <113141.rc575857192@nixpkgs.nixlore.dev>
References: <113141@nixpkgs.nixlore.dev> <113141.rc575857192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113141#discussion_r577643821
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/formiko/default.nix b/pkgs/applications/editors/formiko/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "reStructuredText editor and live previewer";
> +    homepage = "https://github.com/ondratu/formiko";
> +    license = licenses.bsd2; # May be wrong
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = platforms.linux;
> +  };
> +}
> +

Fixed
