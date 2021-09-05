From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Sun, 05 Sep 2021 18:07:10 +0000
Message-ID: <136487.rc702457961@nixpkgs.nixlore.dev>
In-Reply-To: <136487.rc702389366@nixpkgs.nixlore.dev>
References: <136487@nixpkgs.nixlore.dev> <136487.rc702389366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136487#discussion_r702457961
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/jcreinhold/intensity-normalization";
> +    description = "MRI intensity normalization tools";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    license = licenses.asl20;
> +  };
> +
> +}

`nixpkgs-fmt` was fine with the original, but I've changed it.
