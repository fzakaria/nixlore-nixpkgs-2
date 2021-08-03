From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 03 Aug 2021 16:26:14 +0000
Message-ID: <130089.rc681917920@nixpkgs.nixlore.dev>
In-Reply-To: <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r681917920
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/re3/base.nix b/pkgs/games/re3/base.nix
> @@ -0,0 +1,68 @@
> [...]
> +      target_link_libraries(\''${EXECUTABLE} PRIVATE \''${X11_LIBRARIES})
> +    EOF
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source project reverse-engineering Grand Theft Auto";
> +    homepage = "https://github.com/GTAmodding/re3";
> +    license = licenses.free;

```suggestion
    license = licenses.unfree;
```
