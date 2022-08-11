From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Thu, 11 Aug 2022 06:53:49 +0000
Message-ID: <185967.c1211614145@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1211614145
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Aug 11 09:52:55 nixos systemd[1]: Stopping Interception tools...
Aug 11 09:52:56 nixos systemd[1]: interception-tools.service: Deactivated successfully.
Aug 11 09:52:56 nixos systemd[1]: Stopped Interception tools.
Aug 11 09:52:56 nixos systemd[1]: Started Interception tools.
Aug 11 09:52:56 nixos polkitd[7995]: Unregistered Authentication Agent for unix-process:18208:915979 (system bus name :1.105, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
Aug 11 09:52:56 nixos udevmon[18244]: sh: line 1: intercept-input: command not found
Aug 11 09:52:56 nixos udevmon[18245]: sh: line 1: dual-function-keys: command not found
Aug 11 09:52:56 nixos udevmon[18246]: sh: line 1: uinput: command not found
Aug 11 09:52:56 nixos udevmon[18248]: sh: line 1: intercept-input: command not found
Aug 11 09:52:56 nixos udevmon[18249]: sh: line 1: dual-function-keys: command not found
Aug 11 09:52:56 nixos udevmon[18250]: sh: line 1: uinput: command not found
```
here's the relevant part
