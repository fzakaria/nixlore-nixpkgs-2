From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at 2022-02-25
Date: Sat, 26 Feb 2022 19:01:04 +0000
Message-ID: <161867.c1052464325@nixpkgs.nixlore.dev>
In-Reply-To: <161867@nixpkgs.nixlore.dev>
References: <161867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161867#issuecomment-1052464325
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did set that option, my configuration looks like this:
```nix
  services.searx = {
    enable = true;
    package = pkgs.searxng;
    settings.server.secret_key = "blablabla";
  };
```
