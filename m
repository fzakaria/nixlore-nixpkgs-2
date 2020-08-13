From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about common GPU acceleration issues
Date: Thu, 13 Aug 2020 17:36:35 +0000
Message-ID: <95336.rc470127233@nixpkgs.nixlore.dev>
In-Reply-To: <95336.rc469968312@nixpkgs.nixlore.dev>
References: <95336@nixpkgs.nixlore.dev> <95336.rc469968312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95336#discussion_r470127233
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -190,4 +190,62 @@ GPU1:
> [...]
> +user::rw-
> +user:jane:rw-
> +group::rw-
> +mask::rw-
> +other::---</screen>
> +
> +     If you disabled (this functionality of) <command>systemd-logind</command>,
> +     you may need to add the user to the `video` group.

Sounds good! I wondered if 're-login' is a proper verb, so I changed it to *and log in again*.
