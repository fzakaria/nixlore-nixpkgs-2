From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 07 Jun 2021 14:27:41 +0000
Message-ID: <113244.c855977208@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-855977208
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
        # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen network
        network-key = "OeXzQ6A8Vcgt5QJkXScuxeXCtfdKzKev99BRNb3_CWQ=";
        # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen service
        service-key = "62427596fed00fa48c19f95bc85c14d0c618a5f8c130b53ba9a6a6b403bf1507";
```
Is there an option to read keys from a file so that they don't end up in the nix store? Something similar to what wireguard has:
`networking.wireguard.interfaces.<name>.privateKeyFile` instead of `networking.wireguard.interfaces.<name>.privateKey`?
