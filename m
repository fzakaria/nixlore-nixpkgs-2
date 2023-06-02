From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roadrunner: init at 2023.2.2
Date: Fri, 02 Jun 2023 19:02:25 +0000
Message-ID: <227144.rc1214719044@nixpkgs.nixlore.dev>
In-Reply-To: <227144.patch.2375c0f072de@nixpkgs.nixlore.dev>
References: <227144@nixpkgs.nixlore.dev> <227144.patch.2375c0f072de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227144#discussion_r1214719044
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roadrunner/default.nix b/pkgs/servers/roadrunner/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-whstzXfk3gZ8KZ+q1XjjXxUh1jeQEeZbtrKPRKnvVZU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  # One test asserts wrong tmp dir, @see https://github.com/roadrunner-server/roadrunner/issues/1545

I see that this has been fixed, can we enable checks now ?
