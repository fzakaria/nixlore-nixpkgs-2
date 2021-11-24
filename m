From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty terminfo is not available as a separate package
Date: Wed, 24 Nov 2021 19:40:49 +0000
Message-ID: <147215.c978169482@nixpkgs.nixlore.dev>
In-Reply-To: <147215@nixpkgs.nixlore.dev>
References: <147215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147215#issuecomment-978169482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While `kitty.terminfo` is available, it pulls in all of the dependencies of kitty, which are quite big because of OpenGL. It would indeed be better to have a separate terminfo package with minimal dependencies. When I have some time, I'll see if I can do that.

that has been fixed on unstable/21.11
https://github.com/NixOS/nixpkgs/issues/139756
https://github.com/NixOS/nixpkgs/pull/140051

```
nix-store --query --references $(chase result)
/nix/store/83nxpdacirjv274lihiyp18yaa3lyfsf-nix-2.4
/nix/store/9mp06ni69a44dmrjhn28mn15brdry52w-gnused-4.8
/nix/store/fvprxgcxf4px865gdjd81fbwnxcjrg41-coreutils-9.0
/nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8
/nix/store/lhambyc1v2c7qzzr5sq7p449xs1j6pg8-gnugrep-3.7
/nix/store/q4sdqc6skbbsv0m9wmda20qc250in4b4-jq-1.6-bin
```
