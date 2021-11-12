From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] publicsuffix-list: 2019-05-24 -> 2021-09-03
Date: Fri, 12 Nov 2021 17:00:39 +0000
Message-ID: <136680.rc748445914@nixpkgs.nixlore.dev>
In-Reply-To: <136680.patch.79688932812c@nixpkgs.nixlore.dev>
References: <136680@nixpkgs.nixlore.dev> <136680.patch.79688932812c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136680#discussion_r748445914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/publicsuffix-list/default.nix b/pkgs/data/misc/publicsuffix-list/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  in fetchFromGitHub {
>    name = "${pname}-${version}";
>    owner = "publicsuffix";
>    repo = "list";
> -  rev = "a1db0e898956e126de65be1a5e977fbbbbeebe33";
> -  sha256 = "092153w2jr7nx28p9wc9k6b5azi9c39ghnqfnfiwfzv1j8jm3znq";
> +  rev = "2533d032871e1ef1f410fc0754b848d4587c8021";
> +  hash = "sha256-Q8uIXM1CMu8dlWcVoL17M1XRGu3kG7Y7jpx0oHQh+2I=";

```suggestion
  sha256 = "sha256-Q8uIXM1CMu8dlWcVoL17M1XRGu3kG7Y7jpx0oHQh+2I=";
```
