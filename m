From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Tue, 25 May 2021 22:01:58 +0000
Message-ID: <124416.c848297606@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-848297606
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nom-build -A python3 --check
/nix/store/5hdg7s35lgvndaii8jigi1b2mjhrwl11-python3-3.8.9
❯ nix-hash /nix/store/5hdg7s35lgvndaii8jigi1b2mjhrwl11-python3-3.8.9
879718710e16b22c4f2f0974e5f17cf1
```

built on an E5-4640v0, checked on an i7-8700K.
