From: "EtienneBruines" <EtienneBruines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables comment extension missing
Date: Tue, 11 Jul 2023 14:50:47 +0000
Message-ID: <242853.c1630975464@nixpkgs.nixlore.dev>
In-Reply-To: <242853@nixpkgs.nixlore.dev>
References: <242853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242853#issuecomment-1630975464
X-GitHub-Login: EtienneBruines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those problems went away as soon as I added these three kernel modules:

```
    "xt_mark"
    "xt_comment"
    "xt_multiport"
```

It might be a good idea to add those as dependencies somehow to the `cni-plugins` package?
