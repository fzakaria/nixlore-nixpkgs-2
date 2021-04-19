From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slob: unstable-2016-11-03 -> unstable-2020-06-26
Date: Mon, 19 Apr 2021 02:35:06 +0000
Message-ID: <119724.rc615508831@nixpkgs.nixlore.dev>
In-Reply-To: <119724.patch.96419f3b6eda@nixpkgs.nixlore.dev>
References: <119724@nixpkgs.nixlore.dev> <119724.patch.96419f3b6eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119724#discussion_r615508831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
> @@ -24,11 +24,13 @@ buildPythonPackage {
> [...]
>      description = "Reference implementation of the slob (sorted list of blobs) format";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.rycee ];
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ rycee ];
>    };
>  
>  }

```suggestion
  };
}
```
