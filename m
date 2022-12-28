From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: fix build failure
Date: Wed, 28 Dec 2022 17:54:40 +0000
Message-ID: <207992.rc1058509363@nixpkgs.nixlore.dev>
In-Reply-To: <207992.rc1058502668@nixpkgs.nixlore.dev>
References: <207992@nixpkgs.nixlore.dev> <207992.rc1058502668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207992#discussion_r1058509363
X-GitHub-Login: aktaboot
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

yes, they are related to timezones
