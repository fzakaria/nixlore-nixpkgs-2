From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Fri, 09 Dec 2022 01:18:47 +0000
Message-ID: <121711.c1343710073@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-1343710073
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried rebasing onto nixos-unstable this but it no longer runs:

```
__main__.py: __main__.py: cannot execute binary file
```

possibly due to the introduction of binary wrappers.
