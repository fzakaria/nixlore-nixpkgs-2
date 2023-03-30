From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visidata: fix #202165, add shell completions
Date: Thu, 30 Mar 2023 09:15:32 +0000
Message-ID: <223880.r1364682345@nixpkgs.nixlore.dev>
In-Reply-To: <223880@nixpkgs.nixlore.dev>
References: <223880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223880#pullrequestreview-1364682345
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me:

```
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 119: dev/zsh-completion.py: cannot execute: required file not found
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/6an45jz3mi96866ry9086garm3b0z7fd-visidata-2.11.drv' failed with exit code 127;
       last 10 log lines:
       > Processing ./visidata-2.11-py3-none-any.whl
       > Requirement already satisfied: python-dateutil in /nix/store/870gj4dqi1zs6lfysh7kix1628vr2lhc-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages (from visidata==2.11) (2.8.2)
       > Requirement already satisfied: importlib-metadata>=3.6 in /nix/store/s6kgfci26kqjmsgkpzzfqi18nk5xkhna-python3.10-importlib-metadata-6.0.0/lib/python3.10/site-packages (from visidata==2.11) (6.0.0)
       > Requirement already satisfied: zipp>=0.5 in /nix/store/515ggjhxavjhkpabpmac9r8swzxwip0n-python3.10-zipp-3.15.0/lib/python3.10/site-packages (from importlib-metadata>=3.6->visidata==2.11) (3.15.0)
       > Requirement already satisfied: six>=1.5 in /nix/store/jl45bvbs1apwxizp61sjldcbw9a8rbzy-python3.10-six-1.16.0/lib/python3.10/site-packages (from python-dateutil->visidata==2.11) (1.16.0)
       > Installing collected packages: visidata
       > Successfully installed visidata-2.11
       > /build/source
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 119: dev/zsh-completion.py: cannot execute: required file not found
       > /nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6an45jz3mi96866ry9086garm3b0z7fd-visidata-2.11.drv'.
```
