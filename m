From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Tue, 26 Jan 2021 15:53:28 +0000
Message-ID: <110398.c767637931@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#issuecomment-767637931
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation is built successfully, but clicking `Open` from the menu causes `GLib-GIO-ERROR`.

Outputs:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-110398]$ scenebuilder
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Jan 26, 2021 11:01:16 PM com.oracle.javafx.scenebuilder.app.SceneBuilderApp logTimestamp
INFO: JavaFX Scene Builder started

(java:14910): GLib-GIO-ERROR **: 23:01:30.364: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)

```
