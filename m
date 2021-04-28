From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipscan: 3.7.3 -> 3.7.6
Date: Wed, 28 Apr 2021 03:42:00 +0000
Message-ID: <120954.c828118816@nixpkgs.nixlore.dev>
In-Reply-To: <120954@nixpkgs.nixlore.dev>
References: <120954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120954#issuecomment-828118816
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to test:
```
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.32
(java:856158): GLib-GObject-WARNING **: 23:41:07.535: specified class size for type 'SwtTextRenderer' is smaller than the parent type's 'GtkCellRendererText' class size

(java:856158): GLib-GObject-WARNING **: 23:41:07.535: specified class size for type 'SwtPixbufRenderer' is smaller than the parent type's 'GtkCellRendererPixbuf' class size

(java:856158): GLib-GObject-WARNING **: 23:41:07.535: specified class size for type 'SwtToggleRenderer' is smaller than the parent type's 'GtkCellRendererToggle' class size

(Angry IP Scanner:856158): GLib-GObject-WARNING **: 23:41:07.536: cannot register existing type 'GtkWidget'

(Angry IP Scanner:856158): GLib-GObject-CRITICAL **: 23:41:07.536: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:856158): GLib-GObject-WARNING **: 23:41:07.536: cannot register existing type 'GtkBuildable'

(Angry IP Scanner:856158): GLib-GObject-CRITICAL **: 23:41:07.536: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(Angry IP Scanner:856158): GLib-CRITICAL **: 23:41:07.536: g_once_init_leave: assertion 'result != 0' failed

(Angry IP Scanner:856158): GLib-GObject-CRITICAL **: 23:41:07.536: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:856158): Gtk-CRITICAL **: 23:41:07.536: IA__gtk_widget_get_window: assertion 'GTK_IS_WIDGET (widget)' failed

(Angry IP Scanner:856158): Gdk-WARNING **: 23:41:07.536: gdkdrawable-x11.c:952 drawable is not a pixmap or window
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f2dd6e5f97c, pid=856158, tid=856159
#
# JRE version: OpenJDK Runtime Environment (16.0+36) (build 16+36-nixos)
# Java VM: OpenJDK 64-Bit Server VM (16+36-nixos, mixed mode, sharing, tiered, compressed oops, g1 gc, linux-amd64)
# Problematic frame:
# C  [libX11.so.6+0x3097c]  XInternAtom+0x3c
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/tom/.cache/nixpkgs-review/pr-120954/core.856158)
#
# An error report file with more information is saved as:
# /home/tom/.cache/nixpkgs-review/pr-120954/hs_err_pid856158.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
Aborted (core dumped)
```
