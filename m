From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulip-term: init at 0.5.2
Date: Sat, 12 Sep 2020 14:57:45 +0000
Message-ID: <97817.rc487417665@nixpkgs.nixlore.dev>
In-Reply-To: <97817.patch.f1eeb3245e32@nixpkgs.nixlore.dev>
References: <97817@nixpkgs.nixlore.dev> <97817.patch.f1eeb3245e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97817#discussion_r487417665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zulip-term/pytest-executable-name.patch b/pkgs/applications/networking/instant-messengers/zulip-term/pytest-executable-name.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 459aa82..c6e434e 100644
> +--- a/tests/cli/test_run.py
> ++++ b/tests/cli/test_run.py
> +@@ -180,7 +180,7 @@ def test_main_multiple_autohide_options(capsys, options):
> +         assert str(e.value) == "2"
> +     captured = capsys.readouterr()
> +     lines = captured.err.strip('\n')
> +-    lines = lines.split("pytest: ", 1)[1]

any plan to upstream ?
