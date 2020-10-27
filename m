From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncrack: init at 0.7
Date: Tue, 27 Oct 2020 16:05:27 +0000
Message-ID: <101765.rc512824235@nixpkgs.nixlore.dev>
In-Reply-To: <101765.patch.74c6afa7d2bc@nixpkgs.nixlore.dev>
References: <101765@nixpkgs.nixlore.dev> <101765.patch.74c6afa7d2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101765#discussion_r512824235
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ncrack/default.nix b/pkgs/tools/security/ncrack/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl zlib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Network authentication tool";
> +    homepage = "https://nmap.org/ncrack/";
> +    license = licenses.gpl2;

Looking throw the sources I guess:
```suggestion
    license = licenses.gpl2Only;
```
