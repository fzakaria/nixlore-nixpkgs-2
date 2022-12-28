From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: fix build failure
Date: Wed, 28 Dec 2022 17:45:57 +0000
Message-ID: <207992.rc1058502668@nixpkgs.nixlore.dev>
In-Reply-To: <207992.patch.87b4c741b7c4@nixpkgs.nixlore.dev>
References: <207992@nixpkgs.nixlore.dev> <207992.patch.87b4c741b7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207992#discussion_r1058502668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -90,6 +90,8 @@ python3.pkgs.buildPythonApplication rec {
>    disabledTests = [
>      # timing based
>      "test_etag"
> +    "test_bogota"
> +    "test_event_no_dst"

Are those two timing related?
