From: "PointerDilemma" <PointerDilemma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 02 Nov 2024 19:10:57 +0000
Message-ID: <216245.c2453100038@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2453100038
X-GitHub-Login: PointerDilemma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linux-enable-ir-emitter-start` seems to need `/etc/linux-enable-ir-emitter`

```
Nov 02 20:01:50 laptop linux-enable-ir-emitter-start[1239]: terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
Nov 02 20:01:50 laptop linux-enable-ir-emitter-start[1239]:   what():  filesystem error: directory iterator cannot open directory: No such file or directory [etc/linux-ena>
```

works fine when the directory exists
