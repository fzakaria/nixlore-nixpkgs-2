From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ventoy-bin: 1.0.51 -> 1.0.56
Date: Thu, 14 Oct 2021 17:12:51 +0000
Message-ID: <141616.c943556324@nixpkgs.nixlore.dev>
In-Reply-To: <141616@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616#issuecomment-943556324
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI tool is now included (with options to disable certain variants), however I've ran into a problem on NixOS were the included GUI wrapper is unable to auto-detect what GUI type to use (manual selection is fine).

Tested and working:
ventoy-gui --gtk2
ventoy-gui --gtk3
ventoy-gui --qt5

Working on Fedora+Nix but not NixOS:
ventoy-gui

I will investigate how to solve this.
