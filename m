From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Fri, 03 Feb 2023 16:39:41 +0000
Message-ID: <214383.c1416118813@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416118813
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this doesn't seem to be sufficient for me. It looks like the systemd patch needs to be updated:

```
machine # [    6.126209] systemd-cryptsetup[531]: Assertion '(_error) != 0' failed at src/cryptsetup/cryptsetup.c:1327, function attach_luks_or_plain_or_bitlk_by_tpm2(). Aborting.
```

ping @ElvishJerricco @RaitoBezarius @blitz @ymatsiuk @NickCao 

Full build log: https://gist.github.com/flokli/9cdeddd1108eff0c268f3b511fae2a50
