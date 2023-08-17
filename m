From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pv: 1.6.20 -> 1.7.24
Date: Thu, 17 Aug 2023 20:18:18 +0000
Message-ID: <249594.rc1297698827@nixpkgs.nixlore.dev>
In-Reply-To: <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
References: <249594@nixpkgs.nixlore.dev> <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249594#discussion_r1297698827
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.ivarch.com/programs/pv";

```suggestion
    homepage = "https://www.ivarch.com/programs/pv.shtml";
```

Could you also fix the link to the homepage, please? :)
