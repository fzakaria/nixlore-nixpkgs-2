From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipscan: 3.7.3 -> 3.7.4
Date: Fri, 29 Jan 2021 08:18:13 +0000
Message-ID: <111112.c769653015@nixpkgs.nixlore.dev>
In-Reply-To: <111112@nixpkgs.nixlore.dev>
References: <111112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111112#issuecomment-769653015
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
...ew/pr-111112/results/ipscan/bin]$ ./ipscan 
```
Doesn't start in my environment. I'm not sure if it's an issue on my end.
```bash
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.32

(java:21396): GLib-GObject-WARNING **: 09:11:43.981: specified class size for type 'SwtTextRenderer' is smaller than the parent type's 'GtkCellRendererText' class size

(java:21396): GLib-GObject-WARNING **: 09:11:43.981: specified class size for type 'SwtPixbufRenderer' is smaller than the parent type's 'GtkCellRendererPixbuf' class size

(java:21396): GLib-GObject-WARNING **: 09:11:43.981: specified class size for type 'SwtToggleRenderer' is smaller than the parent type's 'GtkCellRendererToggle' class size

(Angry IP Scanner:21396): GLib-GObject-WARNING **: 09:11:44.028: cannot register existing type 'GtkWidget'

(Angry IP Scanner:21396): GLib-GObject-CRITICAL **: 09:11:44.028: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:21396): GLib-GObject-WARNING **: 09:11:44.028: cannot register existing type 'GtkBuildable'

(Angry IP Scanner:21396): GLib-GObject-CRITICAL **: 09:11:44.029: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(Angry IP Scanner:21396): GLib-CRITICAL **: 09:11:44.029: g_once_init_leave: assertion 'result != 0' failed

(Angry IP Scanner:21396): GLib-GObject-CRITICAL **: 09:11:44.029: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:21396): Gtk-CRITICAL **: 09:11:44.029: IA__gtk_widget_get_window: assertion 'GTK_IS_WIDGET (widget)' failed

(Angry IP Scanner:21396): Gdk-WARNING **: 09:11:44.030: gdkdrawable-x11.c:952 drawable is not a pixmap or window
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f0b92a3c636, pid=21396, tid=21397
#
# JRE version: OpenJDK Runtime Environment (15.0.1) (build 15.0.1+0-adhoc..jdk15u-jdk-15.0.1-ga)
# Java VM: OpenJDK 64-Bit Server VM (15.0.1+0-adhoc..jdk15u-jdk-15.0.1-ga, mixed mode, sharing, tiered, compressed oops, g1 gc, linux-amd64)
# Problematic frame:
# C  [libX11.so.6+0x30636]  _XInternAtom+0x246
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/zhd4gciw3fqa8pgr9x33k6zzansr1ckw-systemd-247.2/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /nix/store/ifjqqmdp0hdcd05j0xhxny9vfj4v1h38-ipscan-3.7.4/bin/core.21396)
#
# An error report file with more information is saved as:
# /tmp/hs_err_pid21396.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
Aborted (core dumped)
```
