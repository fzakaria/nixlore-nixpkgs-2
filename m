From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Mon, 11 Sep 2023 13:53:52 +0000
Message-ID: <254435.rc1321595313@nixpkgs.nixlore.dev>
In-Reply-To: <254435.rc1320822308@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev> <254435.rc1320822308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#discussion_r1321595313
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -59,7 +59,7 @@ pub fn check_values<W: io::Write>(
>          .args(["--arg", "attrsPath"])
>          .arg(attrs_file.path())

Good idea, done now!
