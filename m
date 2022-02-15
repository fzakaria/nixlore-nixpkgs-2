From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.expecttest: init at 0.1.3
Date: Tue, 15 Feb 2022 21:33:23 +0000
Message-ID: <160197.rc807333802@nixpkgs.nixlore.dev>
In-Reply-To: <160197.rc807316514@nixpkgs.nixlore.dev>
References: <160197@nixpkgs.nixlore.dev> <160197.rc807316514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160197#discussion_r807333802
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [ "expecttest" ];
> +
> +  meta = with lib; {
> +    description = ''This library implements expect tests (also known as "golden" tests).'';
> +    homepage = "github.com/ezyang/expecttest";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [  ];

I'm unlikely to be a responsive maintainer (sorry about that!). 

I've left this as a draft PR for now in case anyone else wants this packaged merged though.
