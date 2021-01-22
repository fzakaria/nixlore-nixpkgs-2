From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Fri, 22 Jan 2021 23:30:05 +0000
Message-ID: <100155.c765742315@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-765742315
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, editorconfig is not happy:

```
Run echo "$PR_DIFF" | xargs ./bin/editorconfig-checker -disable-indent-size
nixos/modules/services/networking/smokeping.nix:
	244: Wrong indent style found (tabs instead of spaces)
	245: Wrong indent style found (tabs instead of spaces)
	246: Wrong indent style found (tabs instead of spaces)
	247: Wrong indent style found (tabs instead of spaces)
	248: Wrong indent style found (tabs instead of spaces)
	249: Wrong indent style found (tabs instead of spaces)
	250: Wrong indent style found (tabs instead of spaces)
	251: Wrong indent style found (tabs instead of spaces)
	252: Wrong indent style found (tabs instead of spaces)
	253: Wrong indent style found (tabs instead of spaces)
	254: Wrong indent style found (tabs instead of spaces)
	255: Wrong indent style found (tabs instead of spaces)
```
