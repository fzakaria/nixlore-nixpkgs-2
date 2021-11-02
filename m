From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulumi-bin: 3.14.0 -> 3.16.0
Date: Tue, 02 Nov 2021 18:23:08 +0000
Message-ID: <143837.c958015009@nixpkgs.nixlore.dev>
In-Reply-To: <143837@nixpkgs.nixlore.dev>
References: <143837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143837#issuecomment-958015009
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying here but cannot repro, maybe `sleep 1` around this line? We already have `sleep 1` in the script around GH APIs.

```
        sha256=$(nix-prefetch-url "$url")
```
