From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: attempt to fix flatpak-spawn --clear-env
Date: Sat, 13 Mar 2021 18:14:49 +0000
Message-ID: <116236.c798729213@nixpkgs.nixlore.dev>
In-Reply-To: <116236@nixpkgs.nixlore.dev>
References: <116236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116236#issuecomment-798729213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this problem so quickly, but it seems to fail with the same message:
```
[nix-shell:~/.cache/nixpkgs-review/pr-116236]$ flatpak run org.chromium.Chromium
[2:17:0313/100900.326414:ERROR:flatpak_sandbox.cc(576)] Error calling Spawn(): org.freedesktop.DBus.Error.FileNotFound:
Failed to start command: Failed to execute child process “flatpak” (No such file or directory)
```
