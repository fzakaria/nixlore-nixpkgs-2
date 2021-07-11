From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 01:06:40 +0000
Message-ID: <129506.c877724385@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877724385
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing
```
    for el in "${!var:-}[@]"; do
        if [[ "$el" = "$pkg" ]]; then
            return 0
        fi
    done
```
instead of my if condition

I am looking for another package that fails that is available on darwin.
