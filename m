From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 11:46:05 +0000
Message-ID: <131741.rc678224333@nixpkgs.nixlore.dev>
In-Reply-To: <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r678224333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +    rev = "v0.3.1";
> +    sha256 = "0ig08323id84nd9y272hyccky33my2nlhl44m41fxnkrg6xq7z3m";
> +  };
> +
> +  nativeBuildInputs = [ cmake pyqt5 ];
> +
> +  propagatedBuildInputs = [
> +    cmake

You are sure about this?
