From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frappe-bench: init at 5.16.1
Date: Sun, 05 Feb 2023 19:23:32 +0000
Message-ID: <214800.rc1096793533@nixpkgs.nixlore.dev>
In-Reply-To: <214800.patch.7ee7226e5505@nixpkgs.nixlore.dev>
References: <214800@nixpkgs.nixlore.dev> <214800.patch.7ee7226e5505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214800#discussion_r1096793533
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/frappe-bench/default.nix b/pkgs/misc/frappe-bench/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "bench" ];
> +
> +  meta = with lib; {
> +    description = "CLI to manage Multi-tenant deployments for Frappe apps";
> +    homepage = "https://github.com/frappe/bench";
> +    license = with licenses; [ gpl3Only gpl3 ];

oops that looks like a nix-init bug
