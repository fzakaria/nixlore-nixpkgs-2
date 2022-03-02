From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 02 Mar 2022 10:31:28 +0000
Message-ID: <137939.rc817557776@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r817557776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.76.nix b/pkgs/development/libraries/boost/1.76.nix
> @@ -0,0 +1,14 @@
> [...]
> +    urls = [
> +      "mirror://sourceforge/boost/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
> +      "https://dl.bintray.com/boostorg/release/${version}/source/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
> +    ];
> +    # SHA256 from http://www.boost.org/users/history/version_1_76_0.html
> +    sha256 = "953db31e016db7bb207f11432bef7df100516eeb746843fa0486a222e3fd49cb";
> +  };
> +})

```suggestion
```
