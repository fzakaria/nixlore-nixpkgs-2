From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Wed, 12 Apr 2023 13:27:49 +0000
Message-ID: <224420.rc1164137005@nixpkgs.nixlore.dev>
In-Reply-To: <224420.rc1163840970@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.rc1163840970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1164137005
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pacstall";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-Hl/Gq/cZz4RGYKTuyDlrhATAUYEzKEuYIm0JdToN/ZY=";
> +  };
> +
> +  projectDir = src;

looking at ofborg's output it seems you are right (though I'm only guessing)
