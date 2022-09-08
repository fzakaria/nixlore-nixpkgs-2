From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.2.2 -> 1.2.3
Date: Thu, 08 Sep 2022 08:12:50 +0000
Message-ID: <190145.c1240379258@nixpkgs.nixlore.dev>
In-Reply-To: <190145@nixpkgs.nixlore.dev>
References: <190145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190145#issuecomment-1240379258
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One dependency of this PR fails to run:
```
[nix-shell:~/.cache/nixpkgs-review/pr-190145]$ ./results/pulseeffects-legacy/bin/pulseeffects 

(pulseeffects:212448): GLib-GIO-WARNING **: 10:11:48.631: Unable to look up enum nick ‘Downward’ via GType

(pulseeffects:212448): GLib-GIO-ERROR **: 10:11:48.631: The schema default value for key 'mode' in schema 'com.github.wwmm.pulseeffects.compressor' was rejected by the binding mapping .
Trace/breakpoint trap (core dumped)
```
Can not tell if this is connected with this version bump but it would be good if it gets fixed
