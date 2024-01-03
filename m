From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Wed, 03 Jan 2024 13:57:26 +0000
Message-ID: <118628.c1875409942@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-1875409942
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is closed by https://github.com/NixOS/nixpkgs/commit/bba808dbfa89c8d974b248f4bf3c7716312dc704
```nix
  services.printing.enable = true;
  services.avahi.enable = true;
  services.avahi.nssmdns4 = true;
```
