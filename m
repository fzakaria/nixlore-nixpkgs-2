From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asleap: init at 06-20-2021
Date: Thu, 02 Jun 2022 19:27:42 +0000
Message-ID: <175969.rc888334039@nixpkgs.nixlore.dev>
In-Reply-To: <175969.patch.e4b89d723cc1@nixpkgs.nixlore.dev>
References: <175969@nixpkgs.nixlore.dev> <175969.patch.e4b89d723cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175969#discussion_r888334039
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -Dm644 genkeys $out/bin/genkeys
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zackw/asleap";
> +    description = "Recovers weak LEAP and PPTP passwords";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.all;

Should be the default already.

```suggestion
```
