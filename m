From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Fri, 26 Nov 2021 23:32:03 +0000
Message-ID: <147307.rc757717004@nixpkgs.nixlore.dev>
In-Reply-To: <147307.rc756455964@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev> <147307.rc756455964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#discussion_r757717004
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  checkInputs = [ pytestCheckHook requests tox ];
> +  # Skip a test which fails in the nix build environment.
> +  disabledTests = [ "test_abort_download" ];
> +  pythonImportsCheck = [ "servefile" ];
> +
> +  meta = with lib; {
> +    description = "Serve files from shell via a small HTTP server";
> +    homepage = "https://github.com/sebageek/servefile";

Fixed in https://github.com/NixOS/nixpkgs/pull/147307/commits/56357747329500928809fb77566d69b0760c6a00.
