From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Sun, 25 Apr 2021 21:28:56 +0000
Message-ID: <120341.c826392889@nixpkgs.nixlore.dev>
In-Reply-To: <120341@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#issuecomment-826392889
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'd say this is pretty much mergable now. I checked the size impact, and this update actually reduces the closure size by ~150MB:

```
$ nix path-info -S /nix/store/n19vahbsrfhgmbj4kx1ws98npmjw6wsv-stm32cubemx-6.0.1
/nix/store/n19vahbsrfhgmbj4kx1ws98npmjw6wsv-stm32cubemx-6.0.1      1918445376
$ nix path-info -S /nix/store/r6mjqy87mlvna6xqyccm3qbajv8i6djl-stm32cubemx-6.2.1/ 
/nix/store/r6mjqy87mlvna6xqyccm3qbajv8i6djl-stm32cubemx-6.2.1      1765157296
```

Should I squash the commits or will you merge them as-is?
