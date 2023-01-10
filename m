From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 20:19:27 +0000
Message-ID: <209958.rc1066283664@nixpkgs.nixlore.dev>
In-Reply-To: <209958.patch.1142fe9af613@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev> <209958.patch.1142fe9af613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#discussion_r1066283664
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -24,6 +24,9 @@ appimageTools.wrapType2 {
>      ''
>        mv $out/bin/${name} $out/bin/${pname}
>  
> +      wrapProgram $out/bin/${name} \

```suggestion
      wrapProgram $out/bin/${pname} \
```

The file is renamed to `${pname}` the line before this one :)
