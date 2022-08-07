From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Sun, 07 Aug 2022 12:06:19 +0000
Message-ID: <182981.rc939656884@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc936383840@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc936383840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r939656884
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -79,14 +73,19 @@ buildPythonApplication rec {
> [...]
> +    # requires network but is missing the mark
> +    "test_actual_list_freeze"
> +    "test_build_with_no_isolation"
> +    "test_create_venv_first_time"
> +    "test_create_venv_in_project"
> +    "test_find_interpreters_from_venv"
> +    "test_pep582_launcher_for_python_interpreter"
> +    "test_run_with_another_project_root"

solved
