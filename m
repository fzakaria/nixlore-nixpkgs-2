From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags: fix sha256
Date: Sat, 24 Oct 2020 20:08:38 +0000
Message-ID: <101590.c716048579@nixpkgs.nixlore.dev>
In-Reply-To: <101590@nixpkgs.nixlore.dev>
References: <101590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101590#issuecomment-716048579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is really broken here:

```
Exported revision 816.
hash mismatch in fixed-output derivation '/nix/store/dvrx54bbzkjjrgb14gk6pq4g1j5xy6hw-code-r816':
  wanted: sha256:0g9pgnrawf10c26y0xn832skf2ff30scdk3gj12ky0lhg1sa9bfm
  got:    sha256:0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf
```
