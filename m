From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dnspython_1: drop
Date: Wed, 23 Jun 2021 09:20:05 +0000
Message-ID: <127834.rc656915765@nixpkgs.nixlore.dev>
In-Reply-To: <127834.patch.b128806d993a@nixpkgs.nixlore.dev>
References: <127834@nixpkgs.nixlore.dev> <127834.patch.b128806d993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127834#discussion_r656915765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -36,6 +36,7 @@ mapAliases ({
>    blockdiagcontrib-cisco = throw "blockdiagcontrib-cisco is not compatible with blockdiag 2.0.0 and has been removed."; # Added 2020-11-29
>    bugseverywhere = throw "bugseverywhere has been removed: Abandoned by upstream."; # Added 2019-11-27
>    detox = throw "detox is no longer maintained, and was broken since may 2019"; # added 2020-07-04
> +  dns = self.dnspython; # Alias for compatibility, 2017-12-10

```suggestion
  dns = dnspython; # Alias for compatibility, 2017-12-10
```
