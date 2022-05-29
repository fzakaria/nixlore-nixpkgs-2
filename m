From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document pythonRelaxDepsHook
Date: Sun, 29 May 2022 12:54:30 +0000
Message-ID: <175288.rc884266863@nixpkgs.nixlore.dev>
In-Reply-To: <175288.patch.2abfe3f700f4@nixpkgs.nixlore.dev>
References: <175288@nixpkgs.nixlore.dev> <175288.patch.2abfe3f700f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175288#discussion_r884266863
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -663,6 +663,68 @@ However, this is done in it's own phase, and not dependent on whether `doCheck =
> [...]
> +pkg2
> +pkg3>=1.0,<=2.0
> +```
> +
> +we can do:
> +
> +```
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];

Eventually this hook should be included by default in `buildPythonPackage`, but for now it needs to be included manually.
