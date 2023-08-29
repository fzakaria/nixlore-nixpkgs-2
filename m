From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: get_iplayer (and possibly other Perl programs) does not start on Mac OS, due to long shebang line
Date: Tue, 29 Aug 2023 21:00:49 +0000
Message-ID: <212080.c1698138445@nixpkgs.nixlore.dev>
In-Reply-To: <212080@nixpkgs.nixlore.dev>
References: <212080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212080#issuecomment-1698138445
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A stupid workaround for this is
```sh
perl $(nix-build '<nixpkgs>' -A get_iplayer --no-out-link)/bin/.get_iplayer-wrapped <args...>
```
