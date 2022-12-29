From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raider: init at 1.3.1
Date: Thu, 29 Dec 2022 08:13:07 +0000
Message-ID: <208136.rc1058801167@nixpkgs.nixlore.dev>
In-Reply-To: <208136.rc1058551735@nixpkgs.nixlore.dev>
References: <208136@nixpkgs.nixlore.dev> <208136.rc1058551735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208136#discussion_r1058801167
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "raider";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ADBeveridge";
> +    repo = finalAttrs.pname;

Yes. I needed finalAttrs for the version test. But `raider --version` does not return a proper version. So i removed it.
