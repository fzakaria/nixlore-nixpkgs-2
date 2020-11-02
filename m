From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.geary: The name org.freedesktop.secrets was not provided by any .service files
Date: Mon, 02 Nov 2020 14:37:01 +0000
Message-ID: <102487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102487
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Error on startup

**To Reproduce**

Steps to reproduce the behavior:
1. don't use gnome
2. nix-shell -p gnome3.geary
3. geary

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**

```
Error type: GDbusError 2
Message: The name org.freedesktop.secrets was not provided by any .service files

Back trace:
 * geary_problem_report_construct
 * application_client_create_controller_co
 * g_task_return_now
 * g_task_return.part.0
 * application_controller_construct_co
 * g_task_return_now
 * g_task_return.part.0
 * secret_mediator_construct_co
 * g_task_return_now
 * g_task_return.part.0
 * secret_mediator_check_unlocked_co
 * g_task_return_now
 * g_task_return.part.0
 * on_ensure_session
 * g_task_return_now
 * g_task_return.part.0
 * on_service_open_session_aes
 * g_task_return_now
 * g_task_return.part.0
 * reply_cb
 * g_task_return_now
 * g_task_return.part.0
 * g_dbus_connection_call_done
 * g_task_return_now
 * complete_in_idle_cb
 * g_main_context_dispatch
 * g_main_context_iterate.isra.0
 * g_main_context_iteration
 * g_application_run
 * _vala_main
 * __libc_start_main
 * _start
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102487
