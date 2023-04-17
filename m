From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Mon, 17 Apr 2023 19:00:35 +0000
Message-ID: <224420.rc1169163047@nixpkgs.nixlore.dev>
In-Reply-To: <224420.rc1163840573@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.rc1163840573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1169163047
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = version;
> +    hash = "sha256-Hl/Gq/cZz4RGYKTuyDlrhATAUYEzKEuYIm0JdToN/ZY=";
> +  };
> +
> +  projectDir = src;
> +
> +  # Propagating dependencies leads to issues downstream
> +  # We've already patched poetry to prefer "vendored" dependencies

Ok
