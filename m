From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 14:35:24 +0000
Message-ID: <108262.c753626722@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753626722
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I checked `nix-store --verify --check-contents`. There were no errors.
2. Logs: [`strace -fT php -m`](https://0x0.st/-s84.txt), [`strace -fT php -v`](https://0x0.st/-s8y.txt)
3. There's nothing funny that I could find in either of those.
4. I did run a `nixops reboot`, it ends up the same every time. Hm, I am unsure if it is a filesystem issue...
