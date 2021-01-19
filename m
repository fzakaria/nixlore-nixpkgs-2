From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.82 -> 2.83
Date: Tue, 19 Jan 2021 19:27:59 +0000
Message-ID: <109968.c763075630@nixpkgs.nixlore.dev>
In-Reply-To: <109968@nixpkgs.nixlore.dev>
References: <109968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109968#issuecomment-763075630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related paper: https://www.jsof-tech.com/wp-content/uploads/2021/01/DNSpooq_Technical-Whitepaper.pdf

They say there is a high likelihood of an RCE in the DNSSEC code, so yeah, let's go with staging-next. :+1: 

```
❯ nix-build -A dnsmasq
/nix/store/qx5qm0pjgarwjnspxnkny6n2c8qb6ha5-dnsmasq-2.83
```
