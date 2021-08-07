From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinyin-tool: init at 0.1.3
Date: Sat, 07 Aug 2021 10:43:02 +0000
Message-ID: <132951.rc684617406@nixpkgs.nixlore.dev>
In-Reply-To: <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
References: <132951@nixpkgs.nixlore.dev> <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132951#discussion_r684617406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pinyin-tool/default.nix b/pkgs/tools/text/pinyin-tool/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "briankung";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1gwqwxlvdrm4sdyqkvpvvfi6jh6qqn6qybn0z66wm06k62f8zj5b";
> +  };
> +
> +  cargoHash = "sha256:1ixl4bsb8c8dmz9s28a2v5l5f2hi3g9xjy6ribmhybpwmfs4mr4d";

```suggestion
  cargoSha256 = "1ixl4bsb8c8dmz9s28a2v5l5f2hi3g9xjy6ribmhybpwmfs4mr4d";
```
