From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: revised tests failing
Date: Mon, 03 Oct 2022 18:42:02 +0000
Message-ID: <194088.rc986110142@nixpkgs.nixlore.dev>
In-Reply-To: <194088.patch.049c5e902652@nixpkgs.nixlore.dev>
References: <194088@nixpkgs.nixlore.dev> <194088.patch.049c5e902652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194088#discussion_r986110142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -67,25 +67,12 @@ python3Packages.buildPythonApplication rec {
>    '';
>  
>    disabledTests = [
> -    # Disable flaky test and a failing one
> -    "test_android_manifest"
>      "test_sbin_added_to_path"
>      "test_diff_meta"
>      "test_diff_meta2"

Can we add a comment for those? Otherwise much better.
