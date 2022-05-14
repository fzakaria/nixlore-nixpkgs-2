From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki-bin: 2.1.51 -> 2.1.52
Date: Sat, 14 May 2022 10:24:48 +0000
Message-ID: <172938.r973002859@nixpkgs.nixlore.dev>
In-Reply-To: <172938@nixpkgs.nixlore.dev>
References: <172938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172938#pullrequestreview-973002859
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86 and aarch64 darwin.

Could you add this?

```
    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
```

The last PR missed this.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
