From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't strip symbols for zrythm
Date: Sun, 12 Dec 2021 11:30:33 +0000
Message-ID: <150403.c991880705@nixpkgs.nixlore.dev>
In-Reply-To: <150403@nixpkgs.nixlore.dev>
References: <150403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150403#issuecomment-991880705
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, perfect! thanks!

```
Error: Segmentation fault - Backtrace:
../src/utils/backtrace.c (_backtrace_get:345)
../src/zrythm_app.c (segv_handler:148)
??? unknown
../src/project.c (project_save:1939)
../src/project.c (project_autosave_cb:1415)
??? g_timeout_dispatch
??? g_main_context_dispatch
??? g_main_context_iterate.constprop.0
??? g_main_context_iteration
??? g_application_run
../src/main.c (main:42)
??? __libc_start_main
../sysdeps/x86_64/start.S _start
??? unknown
```
