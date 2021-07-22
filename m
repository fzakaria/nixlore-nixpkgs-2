From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Thu, 22 Jul 2021 19:38:06 +0000
Message-ID: <131103.rc675109869@nixpkgs.nixlore.dev>
In-Reply-To: <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r675109869
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "Orange-OpenSource";
> +    repo = "hurl";
> +    rev = version;
> +    sha256 = "0hbyqj794pvvfrg6jgz63mih73bnmnvgmwbv705c2238w7wsgk9w";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Upstream has a [`Cargo.lock`](https://github.com/Orange-OpenSource/hurl/blob/master/Cargo.lock) file. Setting the version to `unstable-XXXX-XX-XX` and using a commit would avoid to ship the file here.
