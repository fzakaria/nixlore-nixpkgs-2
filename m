From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare: 2.3.2 -> 2.3.3
Date: Sat, 21 Aug 2021 12:45:28 +0000
Message-ID: <135013.rc693350535@nixpkgs.nixlore.dev>
In-Reply-To: <135013.patch.bf83782d467b@nixpkgs.nixlore.dev>
References: <135013@nixpkgs.nixlore.dev> <135013.patch.bf83782d467b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135013#discussion_r693350535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -94,6 +94,11 @@ in rec {
>        # Tests use the home directory
>        export HOME="$(mktemp -d)"
>      '';
> +
> +    disabledTests = [
> +    "test_firefox_like_behavior"
> +    "test_if_unmodified_since"

```suggestion
      "test_firefox_like_behavior"
      "test_if_unmodified_since"
```
