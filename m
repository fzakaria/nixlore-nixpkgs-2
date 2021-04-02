From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: 0.9.1 -> 0.10.0
Date: Fri, 02 Apr 2021 19:32:08 +0000
Message-ID: <118352.rc606386859@nixpkgs.nixlore.dev>
In-Reply-To: <118352.rc606384041@nixpkgs.nixlore.dev>
References: <118352@nixpkgs.nixlore.dev> <118352.rc606384041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118352#discussion_r606386859
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -27,50 +28,44 @@
> [...]
>      sortedcontainers
>      sympy
> +    tqdm
>      typing-extensions
>    ];
>  
> -  doCheck = true;
>    # pythonImportsCheck = [ "cirq" "cirq.Circuit" ];  # cirq's importlib hook doesn't work here

BTW, thank you for your many reviews of nixpkgs PRs! I've seen a lot of your reviews over the past few months, and the reviews posted with your ``nixpkgs-review-extensions`` (name??) seem really useful for catching the boring low-hanging-fruit review points.
