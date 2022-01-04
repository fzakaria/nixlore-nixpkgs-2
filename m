From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 04 Jan 2022 19:46:59 +0000
Message-ID: <141883.c1005120218@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1005120218
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attempting to build WebEngine from the latest commit of this PR results in the following error:
```
❯ nix build .#qt6.qtwebengine
error: attribute 'qtlocation' missing

       at /nix/store/86r45zyhl672gcxlkkgb41ah7dsp22br-source/pkgs/development/libraries/qt-6/qtModule.nix:15:29:

           14|   inherit (args) pname;
           15|   version = args.version or srcs.${pname}.version;
             |                             ^
           16|   src = args.src or srcs.${pname}.src;
(use '--show-trace' to show detailed location information)
```
