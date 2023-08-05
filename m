From: "alex-nt" <alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 05 Aug 2023 17:17:53 +0000
Message-ID: <216886.c1666558119@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1666558119
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plmercereau  @deftdawg 

With the following?

```nix
boot = {
    kernelPackages = pkgs.linuxPackages_rpi3;
}
```

Guys, you are giving me hope here, I might burn a few hours tomorrow and check to see what happens. All in all I am still very happy with your config @plmercereau. I have everything working (even i2c, but I didn't get to test spi yet, last time I failed to get spi working). Thanks yet again!
