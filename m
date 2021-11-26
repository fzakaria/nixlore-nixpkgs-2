From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotypist: init at 0.8.2
Date: Fri, 26 Nov 2021 11:47:58 +0000
Message-ID: <147295.rc757439039@nixpkgs.nixlore.dev>
In-Reply-To: <147295.patch.e7e415fee696@nixpkgs.nixlore.dev>
References: <147295@nixpkgs.nixlore.dev> <147295.patch.e7e415fee696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147295#discussion_r757439039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gotypist/default.nix b/pkgs/games/gotypist/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    longDescription = ''
> +      A simple touch-typing tutor that follows Steve Yegge's methodology of
> +      going in fast, slow, and medium cycles.
> +    '';
> +    homepage = "https://github.com/pb-/gotypist";
> +    license = licenses.mit;
> +    maintainers = [ "Paul Baecher" ];
> +    platforms = platforms.unix;

```suggestion
```
buildGoModule sets this by default and it does not need to be repeated and should not be repeated.
