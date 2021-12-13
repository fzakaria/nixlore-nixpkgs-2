From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Mon, 13 Dec 2021 01:15:41 +0000
Message-ID: <97415.rc767360631@nixpkgs.nixlore.dev>
In-Reply-To: <97415.rc598210629@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.rc598210629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r767360631
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +    description = "Google Drive API Python wrapper library";
> +    homepage = "https://github.com/iterative/PyDrive2";
> +    license = licenses.asl20;
> +    maintainers = [ stephenwithph ];

I made it on the list via a different package contribution: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L11149
