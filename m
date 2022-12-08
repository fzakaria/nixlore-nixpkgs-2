From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hunspellDicts.pt-pt + hunspellDicts.pt-br: init at 6.3.0.4
Date: Thu, 08 Dec 2022 18:15:24 +0000
Message-ID: <205144.c1343123788@nixpkgs.nixlore.dev>
In-Reply-To: <205144@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144#issuecomment-1343123788
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under this:

https://github.com/NixOS/nixpkgs/blob/d4ec6e6fe530445d4877f997368588966eb5e8c2/pkgs/development/libraries/hunspell/dictionaries.nix#L268

add

```
 , maintainers ? with maintainers; [ vlaci ]
```

Then modify

https://github.com/NixOS/nixpkgs/blob/d4ec6e6fe530445d4877f997368588966eb5e8c2/pkgs/development/libraries/hunspell/dictionaries.nix#L287

to

```
maintainers = maintainers;
```
