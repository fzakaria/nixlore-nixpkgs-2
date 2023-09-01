From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dorion: init at 1.0.1
Date: Fri, 01 Sep 2023 19:11:51 +0000
Message-ID: <252627.c1703212337@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627#issuecomment-1703212337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having some issuse where it can't find the injection script, can someone else take a look at this? It occurs because of this code: [SpikeHD/Dorion](https://github.com/SpikeHD/Dorion/blob/e8d54162fb7020cc97f32a06cc63a37419f8c7fc/src-tauri/src/injection/injection_runner.rs#L46-L57).

```
Failed to read preinject JS in local dir: No such file or directory (os error 2)
```

```
Dorion ❯ ls ./result/bin
html  icons  injection  plugins  themes  dorion
```
