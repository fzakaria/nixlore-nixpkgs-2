From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-datasets: init at 4.4.0
Date: Tue, 11 Jan 2022 00:28:23 +0000
Message-ID: <154117.rc781674101@nixpkgs.nixlore.dev>
In-Reply-To: <154117.patch.5ee24d78aeaf@nixpkgs.nixlore.dev>
References: <154117@nixpkgs.nixlore.dev> <154117.patch.5ee24d78aeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154117#discussion_r781674101
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    owner = "tensorflow";
> +    repo = "datasets";
> +    rev = "v${version}";
> +    sha256 = "11kbpv54nwr0xf7z5mkj2lmrfqfmcdq8qcpapnqck1kiawr3yad6";
> +  };
> +
> +  patches = [
> +    ./corruptions.patch

```suggestion
    # addresses https://github.com/tensorflow/datasets/issues/3673
    ./corruptions.patch
```
