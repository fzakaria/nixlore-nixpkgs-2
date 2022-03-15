From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: init at 1.3.1308
Date: Tue, 15 Mar 2022 16:16:08 +0000
Message-ID: <164066.rc827164964@nixpkgs.nixlore.dev>
In-Reply-To: <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
References: <164066@nixpkgs.nixlore.dev> <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164066#discussion_r827164964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  pname = "cider";
> +  version = "1.3.1308";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url =
> +      "https://1308-429851205-gh.circle-artifacts.com/0/%7E/Cider/dist/artifacts/Cider-${version}.AppImage";

```suggestion
    url = "https://1308-429851205-gh.circle-artifacts.com/0/%7E/Cider/dist/artifacts/Cider-${version}.AppImage";
```
You are sure this URL stays similar?
