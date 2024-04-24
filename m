From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:20 +0000
Message-ID: <232046.rc1577575564@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577575564
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-MDeWOU1cv6dW8LL2UmdUbSwm0vg4YfxvpTDTb15+/+s=";
> +  };
> +
> +  meta = with lib; {
> +    description = "ACStore, or Attribute Container Storage, provides a stand-alone implementation to read and write attribute container storage files";
> +    downloadPage = "https://github.com/log2timeline/acstore/releases";
> +    homepage = "https://github.com/log2timeline/acstore";

Not much content in the changelog at the moment, but perhaps there will be more in the future.

```suggestion
    homepage = "https://github.com/log2timeline/acstore";
    changelog = "https://github.com/log2timeline/acstore/releases/tag/${version}";
```
