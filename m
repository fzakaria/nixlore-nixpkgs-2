From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddy: init at 2020/04/16
Date: Fri, 21 Aug 2020 12:57:41 +0000
Message-ID: <95857.rc474679601@nixpkgs.nixlore.dev>
In-Reply-To: <95857.patch.868686b79aa2@nixpkgs.nixlore.dev>
References: <95857@nixpkgs.nixlore.dev> <95857.patch.868686b79aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95857#discussion_r474679601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "obdasystems";
> +    repo = "${pname}";
> +    rev = "4514b72ea21d910af8102b5a3c17ffff32b5fa6e";
> +    sha256 = "sha256:18hwdg70y2id4s9i46ypvnihzldkn9awz6wxf0c59q5jxjqrs1ca";
> +  };
> +
> +  propagatedBuildInputs = [
> +    qt5.full

Should be in `buildInputs`.
