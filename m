From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:13:03 +0000
Message-ID: <201562.rc1028476501@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028283485@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028283485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028476501
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    sha256 = "sha256-Q6PQVnBjAjAlR725fyny+RhQFUNwxWGjLDuS5p9JKlU=";
> +  };
> +
> +  patches = [
> +    ./Remove-git-reset.patch
> +    ./Use-locale.h-instead-of-removed-xlocale.h-header.patch
> +    ./Remove-circular-definition-of-AUDIT_FILTER_EXCLUDE.patch
> +    ./Remove-system-controls-table.patch

Absolutely agree, will open that issue and reference it here.
