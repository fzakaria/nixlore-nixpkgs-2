From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 07:17:03 +0000
Message-ID: <181300.r1039889990@nixpkgs.nixlore.dev>
In-Reply-To: <181300@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#pullrequestreview-1039889990
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Errors out with:
```
error: hash mismatch in fixed-output derivation '/nix/store/qrf2r56cv55wklbk09i2kh90nkfl6r87-source.drv':
         specified: sha256-yfqv+aABPSpw62BXpKXtBOp4CdmZfGSks+PojjsM/Vw=
            got:    sha256-AR/uLgNX1VLPEcfUd8cnplMiaoEJlUxQ55Fst62RnbI=
```

You also need to change the commit message for adding yourself as a maintainer to: `maintainers: add hhydraa`
