From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 19:34:37 +0000
Message-ID: <120763.rc621537422@nixpkgs.nixlore.dev>
In-Reply-To: <120763@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r621537422
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Roswell is a Lisp implementation installer/manager, launcher, and much more!";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hiro98 ];
> +    platforms = platforms.linux;
> +    homepage = "https://github.com/roswell/roswell";
> +  };

```suggestion
    homepage = "https://github.com/roswell/roswell";
    mainProgram = "ros";
  };
```
Because the main binary doesn't have the same name as the derivation
