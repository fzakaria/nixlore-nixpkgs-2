From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restish: init at 0.14.0
Date: Fri, 28 Oct 2022 06:28:26 +0000
Message-ID: <191094.rc1007689183@nixpkgs.nixlore.dev>
In-Reply-To: <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
References: <191094@nixpkgs.nixlore.dev> <191094.patch.1b2afed62245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191094#discussion_r1007689183
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/restish/default.nix b/pkgs/applications/misc/restish/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:

```suggestion
, testers
, restish
}:
```
