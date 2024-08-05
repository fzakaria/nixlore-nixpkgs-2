From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HTTPie ignores system certificates
Date: Mon, 05 Aug 2024 03:40:02 +0000
Message-ID: <94666.c2268111140@nixpkgs.nixlore.dev>
In-Reply-To: <94666@nixpkgs.nixlore.dev>
References: <94666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94666#issuecomment-2268111140
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps anyone else who runs into this. I've added the following shell alias to home-manager:
```nix
http = "REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt ${pkgs.httpie}/bin/http";
```
