From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove outdated multiple versions of Qt stuff
Date: Thu, 12 Jan 2023 17:51:35 +0000
Message-ID: <208867.rc1068433876@nixpkgs.nixlore.dev>
In-Reply-To: <208867.rc1060936381@nixpkgs.nixlore.dev>
References: <208867@nixpkgs.nixlore.dev> <208867.rc1060936381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208867#discussion_r1068433876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -2,14 +2,9 @@
> [...]
>  
> -1.  There are usually multiple supported versions of Qt in Nixpkgs.
> -    All of a package's dependencies must be built with the same version of Qt.
> -    This is similar to the version constraints imposed on interpreted languages like Python.
> -2.  Qt makes extensive use of runtime dependency detection.
> -    Runtime dependencies are made into build dependencies through wrappers.
> +However, Qt makes extensive use of runtime dependency detection.
> +In nixpkgs, those runtime dependencies are made into build dependencies through wrappers.

How's this?
