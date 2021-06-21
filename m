From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: use working patch links
Date: Mon, 21 Jun 2021 08:58:34 +0000
Message-ID: <127620.rc655197946@nixpkgs.nixlore.dev>
In-Reply-To: <127620.patch.f845709e9ee8@nixpkgs.nixlore.dev>
References: <127620@nixpkgs.nixlore.dev> <127620.patch.f845709e9ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127620#discussion_r655197946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -20,13 +20,13 @@ in python3Packages.buildPythonApplication rec {
>    patches = [
>      # https://phab.mercurial-scm.org/D10638, needed for below patch to apply
>      (fetchpatch {
> -      url = "https://phab.mercurial-scm.org/file/data/oymk4awh2dd7q6cwjbzu/PHID-FILE-bfcr7qrp5spg42wspxpd/D10638.diff";
> -      sha256 = "0mfi324is02l7cnd3j0gbmg5rpyyqn3afg3f73flnfwmz5njqa5f";
> +      url = "https://phab.mercurial-scm.org/file/data/l7p2r4zcctcr3pzlybv2/PHID-FILE-bwjzxlz6sbegk3s4irik/D10638.diff";
> +      sha256 = "07bhprh5zwl37snn59jsvx0mnp6s0n3hi0zl8zwbb20nlbvfbvfz";

That can likely also be reverted.
