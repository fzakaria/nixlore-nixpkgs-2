From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-fcli: init at 1.0.3
Date: Fri, 19 Nov 2021 12:32:25 +0000
Message-ID: <142809.rc753153791@nixpkgs.nixlore.dev>
In-Reply-To: <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
References: <142809@nixpkgs.nixlore.dev> <142809.patch.9279722555e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142809#discussion_r753153791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aliyun-fcli/updatedeps.sh b/pkgs/tools/admin/aliyun-fcli/updatedeps.sh
> @@ -0,0 +1,14 @@
> +export GOPATH=$(mktemp -d /tmp/aliyunfcli.XXXXXX)

Please wire this into the package as an update script using nix-shell.
