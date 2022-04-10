From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests formats: fix due to tomlkit output change
Date: Sun, 10 Apr 2022 12:51:24 +0000
Message-ID: <168116.r937262487@nixpkgs.nixlore.dev>
In-Reply-To: <168116@nixpkgs.nixlore.dev>
References: <168116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168116#pullrequestreview-937262487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, I personally don't see an issue in this change of behavior (of upstream).

Checked by
```
$ nix build -f pkgs/top-level/release.nix pkgs-lib-tests
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
