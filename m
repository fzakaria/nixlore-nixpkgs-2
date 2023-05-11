From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init backgroundremover at 0.2.1
Date: Thu, 11 May 2023 17:23:26 +0000
Message-ID: <231295.rc1191487024@nixpkgs.nixlore.dev>
In-Reply-To: <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
References: <231295@nixpkgs.nixlore.dev> <231295.patch.4e65c7b0a6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295#discussion_r1191487024
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commandlines/default.nix b/pkgs/development/python-modules/commandlines/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    platforms = platforms.all;
> +    homepage = "https://github.com/chrissimpkins/commandlines";
> +    downloadPage = "https://github.com/chrissimpkins/commandlines/releases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jayrovacsek ];
> +  };
> +
> +  src = fetchPypi {

src right below version
