From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:51:52 +0000
Message-ID: <201562.rc1028504478@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028280727@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028280727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028504478
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  passthru.tests.osquery = nixosTests.osquery;
> +
> +  meta = with lib; {
> +    description = "SQL powered operating system instrumentation, monitoring, and analytics";
> +    homepage = "https://osquery.io";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jdbaldry ];

Added in b204493e716.
