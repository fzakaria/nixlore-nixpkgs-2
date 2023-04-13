From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 13 Apr 2023 07:20:07 +0000
Message-ID: <197547.rc1165106799@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1165106799
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +## `lib.evalModules` {#module-system-lib-evalModules}
> +
> +Evaluate a set of modules.  The result is a set with the attributes:
> +
> +### Parameters {#module-system-lib-evalModules-parameters}
> +
> +#### `modules` {#module-system-lib-evalModules-param-modules}

We don't have a convention yet, but parameter listings should be listed or definition lists IMO. Would be good if we can have online anchors like these there, too.
