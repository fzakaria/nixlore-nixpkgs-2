From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't strip symbols for zrythm
Date: Sun, 12 Dec 2021 11:09:21 +0000
Message-ID: <150403.c991877785@nixpkgs.nixlore.dev>
In-Reply-To: <150403@nixpkgs.nixlore.dev>
References: <150403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150403#issuecomment-991877785
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon yeah I received that, thanks

it's a bit better than the other issue above (at least it shows the function names) although still missing line numbers:
```
??? _backtrace_get
??? log_writer
??? g_log_structured_array
??? g_log_default_handler
??? g_logv
??? g_log
??? tracklist_clone
??? project_clone
??? project_save
??? project_autosave_cb
??? g_timeout_dispatch
??? g_main_context_dispatch
??? g_main_context_iterate.constprop.0
??? g_main_context_iteration
??? g_application_run
??? main
??? __libc_start_main
../sysdeps/x86_64/start.S _start
??? unknown
```
