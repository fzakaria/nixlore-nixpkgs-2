From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: Add required configuration options
Date: Sun, 23 Apr 2023 12:35:38 +0000
Message-ID: <227772.c1519057386@nixpkgs.nixlore.dev>
In-Reply-To: <227772@nixpkgs.nixlore.dev>
References: <227772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227772#issuecomment-1519057386
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service does fail but it probably becomes healthy first. I don't think mautrix supports readiness notifications so IDK what the best option is here. 

Probably the solution is to wait for the log message `mau.init: Startup actions complete in 1.74 seconds, now running forever`. I think when it gets to that point at least the configuration has been parsed.
