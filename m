From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list configureFlags
Date: Mon, 16 May 2022 22:34:31 +0000
Message-ID: <173172.rc874211756@nixpkgs.nixlore.dev>
In-Reply-To: <173172@nixpkgs.nixlore.dev>
References: <173172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173172#discussion_r874211756
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -193,6 +193,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - `security.klogd` was removed.  Logging of kernel messages is handled
>    by systemd since Linux 3.5.
>  
> +- String 'configureFlags' is deprecated and will be removed in release 23.05. Please use a list of strings.
> +

It's good to document the change, but it seems noisy to bother readers with changes that they are equally well informed about by the evaluation warnings.

A "safe to skip" section would be nice.
