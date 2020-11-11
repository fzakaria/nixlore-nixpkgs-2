From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chars: init at 0.5.0
Date: Wed, 11 Nov 2020 00:42:19 +0000
Message-ID: <103363.rc520964984@nixpkgs.nixlore.dev>
In-Reply-To: <103363.patch.b2acf96e8075@nixpkgs.nixlore.dev>
References: <103363@nixpkgs.nixlore.dev> <103363.patch.b2acf96e8075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103363#discussion_r520964984
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chars/default.nix b/pkgs/tools/text/chars/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1pyda3b6svxzc98d7ggl7v9xd0xhilmpjrnajzh77zcwzq42s17l";
> +  };
> +
> +  cargoSha256 = "1ampmw0l2wk2xp4q13aj5shxncqfh4dc3rsmpk2scaivanrsikn5";
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
