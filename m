From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 17 Apr 2021 17:34:12 +0000
Message-ID: <106465.rc615281564@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r615281564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,12 +1,39 @@
> [...]
> +    name = "vpnc-scripts-c0122e891f7";
> +    src = fetchgit {
> +      url = "git://git.infradead.org/users/dwmw2/vpnc-scripts.git";
> +      rev = "c0122e891f7e033f35f047dad963702199d5cb9e";
> +      sha256 = "11b1ls012mb704jphqxjmqrfbbhkdjb64j2q4k8wb5jmja8jnd14";
> +    };
> +
> +    buildInputs = [ makeWrapper ];

```suggestion
    nativeBuildInputs = [ makeWrapper ];
```
