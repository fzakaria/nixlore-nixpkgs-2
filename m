From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script for binfmt fails
Date: Wed, 17 Jun 2020 18:05:29 +0000
Message-ID: <90683.c645533376@nixpkgs.nixlore.dev>
In-Reply-To: <90683@nixpkgs.nixlore.dev>
References: <90683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90683#issuecomment-645533376
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixos-option boot.binfmt.registrations
Value:
{ armv7l-linux = {
  fixBinary = false;
  interpreter = "/nix/store/d805030x8w6qzn3nrjfqd37pgl4rrcwr-bash-4.4-p23/bin/bash -c '\"$@\"' --";
  magicOrExtension = "\\x7fELF\\x01\\x01\\x01\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x00\\x02\\x00\\x28\\x00";
  mask = "\\xff\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xff\\xff\\xff\\xff\\xff\\x00\\xff\\xfe\\xff\\xff\\xff";
  matchCredentials = false;
  offset = null;
  openBinary = false;
  preserveArgvZero = false;
  recognitionType = "magic";
}; }
```
