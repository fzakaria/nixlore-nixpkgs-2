From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Mon, 20 Feb 2023 17:31:30 +0000
Message-ID: <217137.c1437353678@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1437353678
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I have issue with NixOS mirrors. Connectivity to google.com works from my side.

Interesting is also that http responds faster than https.

```
$ time curl -6 http://channels.nixos.org/nixos-unstable
curl -6 http://channels.nixos.org/nixos-unstable  0,00s user 0,00s system 7% cpu 0,046 total
$ time curl -6 https://channels.nixos.org/nixos-unstable
curl -6 https://channels.nixos.org/nixos-unstable  0,03s user 0,00s system 0% cpu 10,622 total
```

I executed these commands 18:31:06 CET.
