From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 doesn't compile on nixos 20.03
Date: Fri, 26 Jun 2020 16:48:53 +0000
Message-ID: <91054.c650282250@nixpkgs.nixlore.dev>
In-Reply-To: <91054@nixpkgs.nixlore.dev>
References: <91054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91054#issuecomment-650282250
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your first hash is base16, try converting it to base32 with ~~“nix hash”~~.

edit:
```
# nix to-base32 sha256:e3e359964ed568008584c4fb2dbcb76b76a848591d1456a783e94dd0c7f6695f
0pv9yv3x0kg9hfkmc50xb54ahxkbnyy2vyy4hj2h0s6m9sb5kqz3
```
