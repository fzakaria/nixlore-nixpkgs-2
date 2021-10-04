From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yascreen: init at 1.86
Date: Mon, 04 Oct 2021 03:44:44 +0000
Message-ID: <139801.c933117041@nixpkgs.nixlore.dev>
In-Reply-To: <139801@nixpkgs.nixlore.dev>
References: <139801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139801#issuecomment-933117041
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch should be fetched from upstream, with a comment:

``` nix
  patches = [
    # fix problems with install 
    (fetchpatch {
      url = "https://github.com/bbonev/yascreen/commit/a30b8fce66a3db9f1194fede30a48424ed3d696b.patch";
      sha256 = lib.fakeSha256;
    })
  ];
```
