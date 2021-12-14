From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive packages are missing a dependency on sed
Date: Tue, 14 Dec 2021 01:29:34 +0000
Message-ID: <150620.c993070460@nixpkgs.nixlore.dev>
In-Reply-To: <150620@nixpkgs.nixlore.dev>
References: <150620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150620#issuecomment-993070460
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MRE:
```
# env -i `which mktextfm` rsfs10
/nix/store/k74kiyaxbn5vnhwxpgyqn20fnh5p962z-texlive-texlive-scripts-58791/scripts/texlive/mktextfm: line 11: sed: command not found
/nix/store/k74kiyaxbn5vnhwxpgyqn20fnh5p962z-texlive-texlive-scripts-58791/scripts/texlive/mktextfm: line 14: sed: command not found
/nix/store/rw08g6pn4hh97lgbx5llcv991fsm0kxy-texlive-combined-full-2021.20210408/share/texmf/web2c/mktex.opt: line 32: uname: command not found
/nix/store/rw08g6pn4hh97lgbx5llcv991fsm0kxy-texlive-combined-full-2021.20210408/share/texmf/web2c/mktex.opt: line 62: mkdir: command not found
/nix/store/rw08g6pn4hh97lgbx5llcv991fsm0kxy-texlive-combined-full-2021.20210408/share/texmf/web2c/mktex.opt: line 1: rm: command not found
```
