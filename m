From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi meet sometimes breaks after switch
Date: Fri, 28 Aug 2026 06:27:26 +0000
Message-ID: <117212.c5449221252@nixpkgs.nixlore.dev>
In-Reply-To: <117212@nixpkgs.nixlore.dev>
References: <117212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117212#issuecomment-5449221252
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
systemd.services.jitsi-videobridge2.after = [ "network-online.target" "prosody.service" ];
```
