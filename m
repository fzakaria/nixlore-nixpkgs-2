From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 13 Jul 2023 12:56:43 +0000
Message-ID: <201562.rc1262520159@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256477716@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256477716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1262520159
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/Remove-system-controls-table.patch b/pkgs/tools/system/osquery/Remove-system-controls-table.patch
> @@ -0,0 +1,157 @@
> [...]
> +-    "/usr/lib/sysctl.d/",
> +-    "/lib/sysctl.d/",
> +-    "/sys"
> +-])
> +diff --git a/tests/integration/tables/system_controls.cpp b/tests/integration/tables/system_controls.cpp
> +deleted file mode 100644
> +--- a/tests/integration/tables/system_controls.cpp
> ++++ /dev/null

I think it's easier to apply the whole patch, made by @jdbaldry.
