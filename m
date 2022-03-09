From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 0.14.2 -> 0.14.3
Date: Wed, 09 Mar 2022 11:26:44 +0000
Message-ID: <162800.rc822550450@nixpkgs.nixlore.dev>
In-Reply-To: <162800.rc819907823@nixpkgs.nixlore.dev>
References: <162800@nixpkgs.nixlore.dev> <162800.rc819907823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162800#discussion_r822550450
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
> @@ -1,11 +1,11 @@
> [...]
> -  vendorSha256 = "sha256-cd2iNMxWmkSWqqkPLYocUG+fCUXoeUXEuGQxjUWQnXk=";
> -  pkgsVersion = "0.9.0-4-gc875fbe";
> -  extrasVersion = "0.7.0-2-gb4c9d21";
> +  version = "0.14.3";
> +  sha256 = "sha256-toEbWUZxnJkUe9jkZRdJrcPXu+CIh62fUKyX38OkXxU=";
> +  vendorSha256 = "sha256-Pj1918TIOGfhkRiFEKkURL4xMFgWroiNsNU6yWzT8yk=";
> +  pkgsVersion = "v0.9.0-6-gbfcc795";
> +  extrasVersion = "v0.7.0-2-gb4c9d21";

> I welcome a possible future maintainer to change this

> just didn't want to do it in this PR

This is very confusing. The change was made in this PR. I was asking that it not be changed?
