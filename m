From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages: enable mingwSupport in base build
Date: Mon, 15 Feb 2021 00:02:59 +0000
Message-ID: <113146.c778865188@nixpkgs.nixlore.dev>
In-Reply-To: <113146@nixpkgs.nixlore.dev>
References: <113146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113146#issuecomment-778865188
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

airwave requires a binary blob:
```
builder for '/nix/store/n2cghv7hmd36w1ng4ffjkqis8wsk0pff-vstsdk368_08_11_2017_build_121.zip.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.
  Please go to http://www.steinberg.net/en/company/developers.html to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 vstsdk368_08_11_2017_build_121.zip
  or
    nix-prefetch-url --type sha256 file:///path/to/vstsdk368_08_11_2017_build_121.zip

  ***
cannot build derivation '/nix/store/cy8dbjarr2i3vlsjvxfwpqzbds5vg1s5-vstsdk368_08_11_2017_build_121.drv': 1 dependencies couldn't be built
```
