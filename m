From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ejabberd: not compiled with sqlite support
Date: Thu, 08 Jun 2023 16:05:28 +0000
Message-ID: <161126.c1582934923@nixpkgs.nixlore.dev>
In-Reply-To: <161126@nixpkgs.nixlore.dev>
References: <161126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161126#issuecomment-1582934923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not.  I've switched to Prosody instead, as it is better
supported on NixOS.

Laurent Meunier ***@***.***> writes:

> Hi @ne9z 
>
> I've the exact same error with nixos 23.05 and ejabberd 23.01.
> ```
> 2023-06-08 14:00:13.978444+02:00 [critical] ***@***.***:exit_or_halt/2:148 Failed to start Erlang application 'sqlite3': no such file or directory: sqlite3.app. This usually means that ejabberd or Erlang was compiled/installed incorrectly.
> ```
>
> Did you find a way to solve this issue?
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/161126#issuecomment-1582830943
> You are receiving this because you were mentioned.
>
> Message ID: ***@***.***>
