From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedepot: init at 0.9.0
Date: Mon, 12 Jun 2023 06:00:13 +0000
Message-ID: <237204.rc1226125063@nixpkgs.nixlore.dev>
In-Reply-To: <237204.rc1225916001@nixpkgs.nixlore.dev>
References: <237204@nixpkgs.nixlore.dev> <237204.rc1225916001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237204#discussion_r1226125063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedepot/default.nix b/pkgs/development/python-modules/filedepot/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  propagatedBuildInputs = [
> +    anyascii
> +  ];
> +
> +  nativeCheckInputs = [
> +    flaky
> +    mock
> +    paste

OK, let's keep it for now. If needed then it can always be removed in the future.

Thanks for checking. Much appreciated.
