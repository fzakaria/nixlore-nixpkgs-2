From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Fri, 01 Oct 2021 18:17:23 +0000
Message-ID: <139454.c932453159@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-932453159
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a `nox-review pr 139454` gives me a mismatched checksum:

```
hash mismatch in fixed-output derivation '/nix/store/d8nfs5d3cc7fcpzvlagwybxs3m528bzx-tutanota-desktop-3.88.3.AppImage':
  wanted: sha256:1fdszc4rxv0ywmbn3r2l0vzf9dh79sv9a35w2wbhkq78k0khwkih
  got:    sha256:0iv6xvfw0rhamdwy3wvgdakpcc99d94rcs5y0bqwphcr47lwf2rk
```
