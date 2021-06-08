From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diodon: init at 1.11.0
Date: Tue, 08 Jun 2021 16:21:49 +0000
Message-ID: <126190.c856911803@nixpkgs.nixlore.dev>
In-Reply-To: <126190@nixpkgs.nixlore.dev>
References: <126190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126190#issuecomment-856911803
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`result/bin/diodon` is giving me this and I don't know how to fix:

```
(diodon:124550): GLib-CRITICAL **: 23:18:18.503: g_file_test: assertion 'filename != NULL' failed

** (diodon:124550): WARNING **: 23:18:18.504: zeitgeist-clipboard-storage.vala:313: Get recent items not successful, error: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.zeitgeist.Engine was not provided by any .service files

** (diodon:124550): WARNING **: 23:18:18.505: zeitgeist-clipboard-storage.vala:125: Could not determine state of privacy mode: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.zeitgeist.Engine was not provided by any .service files
```

The wrapped one crashes with a different error:

```
(.diodon-wrapped:125074): GLib-GIO-ERROR **: 23:21:03.132: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
