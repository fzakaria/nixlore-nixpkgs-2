From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.22 -> 3.23
Date: Tue, 10 Aug 2021 11:14:49 +0000
Message-ID: <133216.c895943208@nixpkgs.nixlore.dev>
In-Reply-To: <133216@nixpkgs.nixlore.dev>
References: <133216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133216#issuecomment-895943208
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks direwolf, cc @lasandell.

```
/build/source/src/dwgpsd.c:64:2: error: #error libgps API version might be incompatible.
   64 | #error libgps API version might be incompatible.
      |  ^~~~~
```
