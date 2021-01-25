From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrentqueue: init at 1.0.2.
Date: Mon, 25 Jan 2021 17:56:34 +0000
Message-ID: <110319.rc563927217@nixpkgs.nixlore.dev>
In-Reply-To: <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
References: <110319@nixpkgs.nixlore.dev> <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110319#discussion_r563927217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concurrentqueue/default.nix b/pkgs/development/libraries/concurrentqueue/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/{lib,include}
> +    cp bin/libtbb.a $out/lib
> +    cp ../*.h $out/include
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A fast multi-producer, multi-consumer lock-free concurrent queue for C++11";

```suggestion
    description = "A fast multi-producer, multi-consumer lock-free concurrent queue for C++11";
```

Treewide will be easier if everything has a standard format.
