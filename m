From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: 7.4.156 -> 7.5.176
Date: Thu, 19 Oct 2023 08:44:51 +0000
Message-ID: <257104.c1770344489@nixpkgs.nixlore.dev>
In-Reply-To: <257104@nixpkgs.nixlore.dev>
References: <257104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257104#issuecomment-1770344489
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino I'm using
```nix
  services.unifi = {
    enable = true;
    unifiPackage = pkgs.unifi6;
};
```
How would be the correct `serivices.unifi.jrePackge` be for that controller?
