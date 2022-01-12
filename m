From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Wed, 12 Jan 2022 10:21:53 +0000
Message-ID: <153896.rc782923710@nixpkgs.nixlore.dev>
In-Reply-To: <153896.rc781789216@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.rc781789216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782923710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-sfYa8hnLL+lmtft5oZISTy5jo/end6w8rfKVexqBvqg=";
> +  };
> +
> +  postPatch = ''
> +    echo "${version}" > VERSION.txt

https://github.com/KieranWynn/pyquaternion/blob/master/setup.py#L14-L15
