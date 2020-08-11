From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openems: init at unstable-2020-02-15
Date: Tue, 11 Aug 2020 17:36:34 +0000
Message-ID: <95196.rc468750625@nixpkgs.nixlore.dev>
In-Reply-To: <95196.patch.6ba2a60e283d@nixpkgs.nixlore.dev>
References: <95196@nixpkgs.nixlore.dev> <95196.patch.6ba2a60e283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95196#discussion_r468750625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
> @@ -0,0 +1,75 @@
> +{ stdenv

since lib will be used a lot
```suggestion
{ stdenv
, lib
```
