From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sun, 01 Aug 2021 15:42:04 +0000
Message-ID: <132082.c890541799@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#issuecomment-890541799
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, should I add a declarative connection for nordvpn? like this
```nix
{
  services.nordvpn = {
    enable = true;
    username = "<>";
    password = "<>";
    country = "JP";
    ...
  };
}
```?
