From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 13:32:20 +0000
Message-ID: <123287.rc643106392@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643106392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    longDescription = ''
> +      Arcan  is a portable and fast self-sufficient multimedia engine for
> +      advanced visualization and analysis work in a wide range of applications
> +      e.g. game development, real-time streaming video,  monitoring  and
> +      surveillance, up to and including desktop compositors and window managers.
> +    '';
> +    homepage = "https://github.com/letoram/${pname}";
> +    changelog = "https://github.com/letoram/${pname}/releases/tag/${version}";

```suggestion
    homepage = "https://github.com/letoram/arcan";
    changelog = "https://github.com/letoram/arcan/releases/tag/${version}";
```

My browser is not capable to parse nix files to give me a link to the right homepage.
