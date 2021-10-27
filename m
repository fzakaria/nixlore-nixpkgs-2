From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: regression for ozone/wayland
Date: Wed, 27 Oct 2021 16:57:16 +0000
Message-ID: <133331.c953121058@nixpkgs.nixlore.dev>
In-Reply-To: <133331@nixpkgs.nixlore.dev>
References: <133331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133331#issuecomment-953121058
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on 1.30.89:

```
8556:8556:1027/175701.748543:ERROR:wayland_connection.cc(133)] Failed to load wayland client libraries.
[8556:8556:1027/175701.748576:FATAL:ozone_platform_wayland.cc(211)] Failed to initialize Wayland platform
[1027/175701.753441:ERROR:process_memory_range.cc(75)] read out of range
/nix/store/bq9983b5al5ziffcja66didf8b50wznn-brave-1.30.89/bin/.brave-wrapped: line 48:  8556 Trace/breakpoint trap   (core dumped) "$HERE/brave" "$@"
```
