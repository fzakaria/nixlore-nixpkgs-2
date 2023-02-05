From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: set zig to zig_0_10
Date: Sun, 05 Feb 2023 02:50:42 +0000
Message-ID: <214630.c1416907690@nixpkgs.nixlore.dev>
In-Reply-To: <214630@nixpkgs.nixlore.dev>
References: <214630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214630#issuecomment-1416907690
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> zig.version
> "0.10.1"
> ```
> 
> 
>      
>   
> 
> 0.10 seems to be the default, so the rationale seems unclear

Not really, since

```
  zig = if stdenv.isDarwin then zig_0_9 else zig_0_10;
```
