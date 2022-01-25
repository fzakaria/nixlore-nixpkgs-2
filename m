From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 12:06:35 +0000
Message-ID: <154168.rc791646162@nixpkgs.nixlore.dev>
In-Reply-To: <154168.rc791592654@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.rc791592654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791646162
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -144,19 +116,15 @@ def cmd(
>          self,
>          monitor_socket_path: Path,
>          shell_socket_path: Path,
> -        allow_reboot: bool = False,  # TODO: unused, legacy?

(it was broken on top of being legacy, see:

```ipython
In [1]: (
   ...:     1
   ...:     if False else
   ...:     "aaa"
   ...:     "bbb"
   ...:     "ccc"
   ...: )
Out[1]: 'aaabbbccc'
```
