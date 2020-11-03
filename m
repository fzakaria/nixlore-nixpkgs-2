From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 03 Nov 2020 11:10:01 +0000
Message-ID: <102613.rc516588409@nixpkgs.nixlore.dev>
In-Reply-To: <102613.patch.6f845f7622da@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev> <102613.patch.6f845f7622da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#discussion_r516588409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -920,7 +920,7 @@ because their behaviour is different:
>  * `checkInputs ? []`: Dependencies needed for running the `checkPhase`. These
>    are added to `nativeBuildInputs` when `doCheck = true`. Items listed in
>    `tests_require` go here.
> -* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
> +* `requiredPythonModules ? []`: Aside from propagating dependencies,

need fixing
