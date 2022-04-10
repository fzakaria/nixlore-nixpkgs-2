From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder ... failed to produce output path for output 'out' when building sytemd service
Date: Sun, 10 Apr 2022 09:06:45 +0000
Message-ID: <168112.c1094224701@nixpkgs.nixlore.dev>
In-Reply-To: <168112@nixpkgs.nixlore.dev>
References: <168112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168112#issuecomment-1094224701
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I also have the same error when trying to `nixos-rebuild switch --upgrade` with the similar error:
```
error: builder for '/nix/store/4j7h33s79d3x6q182w30fdz74ijijch2-gpg-agent-ssh.socket.drv' failed to produce output path for output 'out' at '/nix/store/4j7h33s79d3x6q182w30fdz74ijijch2-gpg-agent ... truncated
```
Not sure if this is related.
