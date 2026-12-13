From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:16:31 +0000
Message-ID: <584100.rc4905234965@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.e383ea7ee274@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.e383ea7ee274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905234965
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171631.gXiuzk4rj80KN9EFvw0YPjC_hn_7qmCEXMYHstZX5AI@z>

> diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
> @@ -109,32 +115,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> -
>    __darwinAllowLocalNetworking = true;
>  
>    pythonImportsCheck = [ "devpi_server" ];
>  
>    passthru = {
> -    # bulk updater uses wrong tag
> -    skipBulkUpdate = true;

Keep `skipBulkUpdate`
