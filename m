From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeronet-conservancy: init, zeronet: mark as vulnerable
Date: Sat, 21 May 2022 16:56:55 +0000
Message-ID: <173900.rc878730277@nixpkgs.nixlore.dev>
In-Reply-To: <173900.patch.cb25cb425fd2@nixpkgs.nixlore.dev>
References: <173900@nixpkgs.nixlore.dev> <173900.patch.cb25cb425fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173900#discussion_r878730277
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet-conservancy/default.nix b/pkgs/applications/networking/p2p/zeronet-conservancy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    longDescription = ''
> +      zeronet-conservancy is a fork/continuation of ZeroNet project (that has
> +      been abandoned by its creator) that is dedicated to sustaining existing
> +      p2p network and developing its values of decentralization and freedom,
> +      while gradually switching to a better designed network.
> +    '';
> +    homepage = "https://github.com/zeronet-conservancy/zeronet-conservancy";
> +    license = licenses.gpl2;

https://github.com/zeronet-conservancy/zeronet-conservancy/blob/master/LICENSE
```suggestion
    license = licenses.gpl3Only;
```
