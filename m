From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: 2.5.0 -> 2.5.2, openvpn_24: 2.4.9 -> 2.4.11
Date: Wed, 26 May 2021 20:01:58 +0000
Message-ID: <124154.c849079301@nixpkgs.nixlore.dev>
In-Reply-To: <124154@nixpkgs.nixlore.dev>
References: <124154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124154#issuecomment-849079301
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy for me, nixos x86_64, `nixosTests.initrd-network-openvpn` appears (*already*) broken for me - can anyone confirm?

```
ovpnclient # %GOptions error: Unrecognized option or missing or extra parameter(s) in /dev/stdin:8: iproute (2.5.0)
ovpnclient # Use --help for more information.
```

`nixosTests.prometheus-exporters.openvpn` happy though.
