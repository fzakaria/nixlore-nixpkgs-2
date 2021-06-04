From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 15:57:16 +0000
Message-ID: <125418.c854834473@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#issuecomment-854834473
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc 
```
./result/bin/nixos-test-driver
>>> start_all()
starting all VLans
starting all VMs
```

Does this UX make sense to you? (else, we would have to rename `start_all` to `start_guests`, which is arguably worse an undertaking and less even so would it actually be better)

When in doubt, let's agree on optimizing for UX, please. :smile:
