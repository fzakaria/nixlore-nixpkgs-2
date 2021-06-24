From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetpu-compiler: init at 15.0
Date: Thu, 24 Jun 2021 15:44:54 +0000
Message-ID: <127909.rc658068593@nixpkgs.nixlore.dev>
In-Reply-To: <127909.rc657829486@nixpkgs.nixlore.dev>
References: <127909@nixpkgs.nixlore.dev> <127909.rc657829486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127909#discussion_r658068593
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix b/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://packages.cloud.google.com/apt/pool/${pname}_${version}_amd64_${sha256}.deb";
> +    sha256 = "ce03822053c2bddbb8640eaa988396ae66f9bc6b9d6d671914acd1727c2b445a";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    libcxx

It should, moved it.
