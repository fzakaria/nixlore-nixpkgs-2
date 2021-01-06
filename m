From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: fix build under go1.15
Date: Wed, 06 Jan 2021 07:54:03 +0000
Message-ID: <107940.rc552419987@nixpkgs.nixlore.dev>
In-Reply-To: <107940@nixpkgs.nixlore.dev>
References: <107940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107940#discussion_r552419987
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/credhub-cli/test.diff b/pkgs/tools/admin/credhub-cli/test.diff
> @@ -0,0 +1,21 @@
> +diff --git a/config/config_test.go b/config/config_test.go
> +index 2b7137a..3112a92 100644
> +--- a/config/config_test.go
> ++++ b/config/config_test.go
> +@@ -3,6 +3,7 @@
> + package config_test
> +

This file isn't needed now.
