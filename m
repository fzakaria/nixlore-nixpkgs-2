From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophernotes: init at 0.7.1
Date: Sat, 08 Aug 2020 00:58:29 +0000
Message-ID: <94902.rc467341046@nixpkgs.nixlore.dev>
In-Reply-To: <94902.patch.d64d676546c1@nixpkgs.nixlore.dev>
References: <94902@nixpkgs.nixlore.dev> <94902.patch.d64d676546c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94902#discussion_r467341046
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gophernotes/default.nix b/pkgs/applications/editors/gophernotes/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1ylqf1sx0h2kixnq9f3prn3sha43q3ybd5ay57yy5z79qr8zqvxs";
> +
> +  meta = with lib; {
> +    description = "Go kernel for Jupyter notebooks";
> +    homepage = "https://github.com/gopherdata/gophernotes";
> +    license = licenses.asl20;

[Should be MIT](https://github.com/gopherdata/gophernotes/blob/master/LICENSE)
