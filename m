From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create maddy nixos module
Date: Wed, 11 Aug 2021 15:24:06 +0000
Message-ID: <133256.c896921342@nixpkgs.nixlore.dev>
In-Reply-To: <133256@nixpkgs.nixlore.dev>
References: <133256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133256#issuecomment-896921342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this:
```
systemd.packages = [ pkgs.maddy ];
systemd.services.maddy.wantedBy = [ "multi-user.target" ];
```

Nice and simple.
