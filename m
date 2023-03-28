From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 10:31:00 +0000
Message-ID: <223518.c1486608468@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1486608468
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mic92's suggestion: could you set `LD_DEBUG=libs` to figure out which libcrypt is loaded?

EG:

```nix
systemd.services.pleroma.environment.LD_DEBUG = "libs"
```
