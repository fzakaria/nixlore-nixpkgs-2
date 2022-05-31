From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtop: init at 0.3.1
Date: Tue, 31 May 2022 23:56:56 +0000
Message-ID: <167497.rc886217806@nixpkgs.nixlore.dev>
In-Reply-To: <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev> <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497#discussion_r886217806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "tbvdm";
> +    repo = "sigtop";
> +    # `portable` branch
> +    rev = "069dd4d0526a795c00eb34dd1112637f6d8994a4";
> +    sha256 = "1gmxyjx7kbr2n33aq84ipa2pfhrdw7v7ggz01qd54nqyvp8hdbzs";
> +  };
> +
> +  buildInputs = [ openssl pkg-config ];

pkg-config goes to nativeBuildInputs.
