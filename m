From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Fri, 22 Jan 2021 08:44:51 +0000
Message-ID: <109735.rc562472898@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r562472898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/breakpad/default.nix b/pkgs/development/misc/breakpad/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source multi-platform crash reporting system";
> +    homepage = "https://chromium.googlesource.com/breakpad";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ berberman ];
> +    platforms = with platforms; linux ++ darwin ++ windows;

```suggestion
    platforms = platforms.all;
```
