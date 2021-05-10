From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Mon, 10 May 2021 23:34:04 +0000
Message-ID: <122442.rc629747890@nixpkgs.nixlore.dev>
In-Reply-To: <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev> <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#discussion_r629747890
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -53,20 +51,14 @@ buildPythonPackage rec {
>      "test_prerun_reqs_v1"
>      "test_prerun_reqs_v2"
>      # Assertion error with negative numbers; maybe requieres an ansible update?
> -    "test_negative"
> -    "test_example"
> -    "test_playbook"
>      "test_included_tasks"
> -    "test_long_line"

Any reason these tests below are in a separate block? It would be nice to have them aggregated by failure type (same exception, same root cause) and have a comment why they are failing.
