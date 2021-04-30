From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Fri, 30 Apr 2021 16:36:46 +0000
Message-ID: <121222.c830216787@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-830216787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `RemoveIPC` and `@ipc` duplicate?

Apparently not.

```
SystemCallFilter=~_sysctl acct add_key adjtimex afs_syscall bdflush bpf break capset chown chown32 chroot clock_adjtime clock_adjtime64 clock_settime clock_settime64 create_module delete_module fanotify_init fanotify_mark fchown fchown32 fchownat finit_module fsconfig fsmount fsopen fspick ftime get_kernel_syms getpmsg gtty idle init_module ioperm iopl kexec_file_load kexec_load keyctl lchown lchown32 lock lookup_dcookie modify_ldt mount move_mount mpx nfsservctl open_by_handle_at open_tree pciconfig_iobase pciconfig_read pciconfig_write perf_event_open pidfd_getfd pivot_root prof profil ptrace putpmsg query_module quotactl reboot request_key rtas security setdomainname setfsuid setfsuid32 setgid setgid32 setgroups setgroups32 sethostname setregid setregid32 setresgid setresgid32 setresuid setresuid32 setreuid setreuid32 settimeofday setuid setuid32 sgetmask ssetmask stime stty subpage_prot swapoff swapon sys_debug_setcontext sysfs tuxcall ulimit umount umount2 uselib ustat vhangup vm86 vm86old vserver
```
