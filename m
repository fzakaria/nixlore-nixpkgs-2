From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: gnome-terminal does not start
Date: Sun, 01 Nov 2020 15:35:02 +0000
Message-ID: <102358.c720106934@nixpkgs.nixlore.dev>
In-Reply-To: <102358@nixpkgs.nixlore.dev>
References: <102358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102358#issuecomment-720106934
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed for me by setting in `configuration.nix`:

```
programs.gnome-terminal.enable = true;
```
