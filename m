From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 06:55:49 +0000
Message-ID: <127736.c866580244@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866580244
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer thank you for the explanation. I also found a reference commit [here](https://github.com/NixOS/nixpkgs/commit/81194eef45e2c03018687be60c2c695a1729df36#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576)

I'm guessing it could be rewritten as 
```
    case "${var[@]}" in
        *" $pkg "*) return 0 ;;
    esac
```
testing this right now
