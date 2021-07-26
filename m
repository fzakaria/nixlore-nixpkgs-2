From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Mon, 26 Jul 2021 12:09:48 +0000
Message-ID: <131103.rc676545149@nixpkgs.nixlore.dev>
In-Reply-To: <131103.rc675109869@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.rc675109869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r676545149
X-GitHub-Login: eonpatapon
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

Actually the `Cargo.lock` is included in the 1.2.0 source tree. So it is preferable to just specify the cargoSha256 ?
