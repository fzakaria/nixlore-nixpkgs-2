From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect-hash: init at 0.4.1
Date: Fri, 27 Nov 2020 23:22:51 +0000
Message-ID: <97823.rc531806103@nixpkgs.nixlore.dev>
In-Reply-To: <97823.patch.f825a02eb1dd@nixpkgs.nixlore.dev>
References: <97823@nixpkgs.nixlore.dev> <97823.patch.f825a02eb1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97823#discussion_r531806103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/perfect-hash/default.nix b/pkgs/development/tools/misc/perfect-hash/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      A given code template is filled with parameters, such that the
> +      output is code which implements the hash function. Templates can
> +      easily be constructed for any programming language.
> +    '';
> +
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.kaction ];
> +

```suggestion
    longDescription = ''
      Generate a minimal perfect hash function for a given set of keys.
      A given code template is filled with parameters, such that the
      output is code which implements the hash function. Templates can
      easily be constructed for any programming language.
    '';
    license = licenses.bsd3;
    maintainers = [ maintainers.kaction ];

```
