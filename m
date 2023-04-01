From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: support user provided RIME data packages
Date: Sat, 01 Apr 2023 06:19:06 +0000
Message-ID: <219315.c1492849033@nixpkgs.nixlore.dev>
In-Reply-To: <219315@nixpkgs.nixlore.dev>
References: <219315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315#issuecomment-1492849033
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly prefer #224042 over this. `NIX_RIME_DATA_DIR` is already causing too much trouble for me since #167032. It's hard to update unless reboot (relogin not always work for NixOS). It's impure. It's hard to debug when something went wrong (eg. systemd user services isolates envvars).

Environment variables should be considered harmful.
