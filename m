From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 16:25:23 +0000
Message-ID: <113244.c855262769@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-855262769
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the example from the manual to test this module:
```
error:
       Failed assertions:
       - The webhook's private key must be defined and of a 44 byte length.
```
The manual mentions `srht-keygen` but I don't understand how to get it working. I think the manual and the error message should contain `nix-shell` command to start `srht-keygen`.
