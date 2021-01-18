From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Mon, 18 Jan 2021 12:29:24 +0000
Message-ID: <91923.c762220011@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-762220011
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `2020.7` right now and it's working for me. My current config is:

```
  networking.wireguard.enable = true;
  networking.iproute2.enable = true;

  services.mullvad-vpn.enable = true;
```
