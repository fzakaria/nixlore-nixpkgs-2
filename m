From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 17 Jan 2022 00:27:27 +0000
Message-ID: <147036.rc785572885@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc785531980@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc785531980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r785572885
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkPhase = ''
> +    $out/bin/bikeshed test
> +  '';

I tried `pytest` on either of those, but it didn't find any tests. So I removed it now from the nix files.
