From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:21:24 +0000
Message-ID: <584100.rc4862276083@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4862276083
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209192124.VJlwr7iCj0egnQYeyiqyKl_3SrxjddrI75H91aIgaCI@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix

```suggestion  
```

`nix-update-script` (which is the default for python packages) will do the right thing and fall back from revisions to tags.
