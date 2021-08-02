From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Mon, 02 Aug 2021 21:57:15 +0000
Message-ID: <132082.c891360608@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#issuecomment-891360608
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example
```nix
  services.nordvpn = {
    enable = true;

    connect = {
      autoconnect = true;
      username = "<username>";
      passwordFile = "${pkgs.writeText "nordvpn-pass" "<password>"}";
      connectLocation = "UK";
    };
  };
```
