From: "MartinElvar" <MartinElvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_ls: 0.14.6 -> 0.15.1
Date: Thu, 13 Jul 2023 14:03:00 +0000
Message-ID: <241108.c1634304787@nixpkgs.nixlore.dev>
In-Reply-To: <241108@nixpkgs.nixlore.dev>
References: <241108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241108#issuecomment-1634304787
X-GitHub-Login: MartinElvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating my elixir-ls has stopped working. I'm getting the following when running it.

```
running /nix/store/f2sgzwbiz6s963zw0z4ssamskz2jyxag-elixir-ls-0.15.1/bin/launch.sh
Looking for ASDF install in /home/saturn/.asdf/asdf.sh
Content-Length: 103

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Started ElixirLS v0.15.1","type":3}}Content-Length: 115

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Running in /home/saturn/nixos-config","type":3}}Content-Length: 130

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"ElixirLS built with elixir \"1.15.2\" on OTP \"25\"","type":3}}Content-Length: 151

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Running on elixir \"1.15.2 (compiled with Erlang/OTP 25)\" on OTP \"25\"","type":3}}Content-Length: 109

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Protocols are not consolidated","type":3}}Content-Length: 176

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Elixir sources not found (checking in /build/source). Code navigation to Elixir modules disabled.","type":3}}
```
