From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgoss: init at 0.3.16
Date: Mon, 31 May 2021 17:54:57 +0000
Message-ID: <124077.rc642620839@nixpkgs.nixlore.dev>
In-Reply-To: <124077.rc641868328@nixpkgs.nixlore.dev>
References: <124077@nixpkgs.nixlore.dev> <124077.rc641868328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124077#discussion_r642620839
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dgoss/default.nix b/pkgs/tools/misc/dgoss/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +          inherit goss;
> +        })
> +      ];
> +      fake = {
> +        external = [ "docker" ];
> +      };
> +    };
> +  };

> What is this doing?

I'm not sure I understand the scope of "this" in your question. Do you mean the `set-goss-path.sh` file ? It just sets an environment variable to the path of `goss` binary.

> Why are we not just using echo to write that one file?

I'm not sure I understand your question. Do you mean the `set-goss-path.sh` file ? I had not thought about using echo to write it, I'll try
