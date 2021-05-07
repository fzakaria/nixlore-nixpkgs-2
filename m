From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prism: init at 0.1.1
Date: Fri, 07 May 2021 14:50:50 +0000
Message-ID: <121869.rc628271960@nixpkgs.nixlore.dev>
In-Reply-To: <121869.patch.2bee7fa739f2@nixpkgs.nixlore.dev>
References: <121869@nixpkgs.nixlore.dev> <121869.patch.2bee7fa739f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121869#discussion_r628271960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/prism/default.nix b/pkgs/applications/video/prism/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "muesli";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:0q7q7aj3fm45bnx6hgl9c1ll8na16x6p7qapr0c4a6dhxwd7n511";
> +  };
> +
> +  vendorSha256 = "sha256:1mkd1s9zgzy9agy2rjjk8wfdga7nzv9cmwgiarfi4xrqzj4mbaxq";

```suggestion
    sha256 = "0q7q7aj3fm45bnx6hgl9c1ll8na16x6p7qapr0c4a6dhxwd7n511";
  };

  vendorSha256 = "1mkd1s9zgzy9agy2rjjk8wfdga7nzv9cmwgiarfi4xrqzj4mbaxq";
```
