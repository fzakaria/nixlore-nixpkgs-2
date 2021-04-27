From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 05:17:48 +0000
Message-ID: <120763.rc620872226@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r645445375@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r645445375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r620872226
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Roswell is a Lisp implementation installer/manager, launcher, and much more!";
> +    license = lib.licenses.mit;
> +    maintainers = [lib.maintainers.hiro98];
> +    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/roswell/roswell";
> +  };
> +}

```suggestion
  meta = with lib; {
    description = "Roswell is a Lisp implementation installer/manager, launcher, and much more!";
    license = licenses.mit;
    maintainers = with maintainers; [ hiro98 ];
    platforms = platforms.linux;
    homepage = "https://github.com/roswell/roswell";
  };
}
```
