From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: fix cross; clarify license
Date: Mon, 12 Apr 2021 13:11:54 +0000
Message-ID: <118930.r633518218@nixpkgs.nixlore.dev>
In-Reply-To: <118930@nixpkgs.nixlore.dev>
References: <118930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118930#pullrequestreview-633518218
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I requested a review from you because we talked about this in #112888.

Oh, I didn't remember that but at least it explains why I've seen that file before.
Diff LGTM, thanks for the comment. I cannot verify `cvs_cv_func_printf_ptr=yes` without looking at the code but I guess it should be fine if you've tested it (I'm not using cvs in any way).
**Edit:** At least Gentoo conditionally uses that trick as well:
```
	if tc-is-cross-compiler ; then
		# Sane defaults when cross-compiling (as these tests want to
		# try and execute code).
		export cvs_cv_func_printf_ptr="yes"
	fi
```

Reviewed-by: primeos <primeos@users.noreply.github.com>
