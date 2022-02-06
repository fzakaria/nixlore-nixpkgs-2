From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cchardet: fix build on non-x86_64
Date: Sun, 06 Feb 2022 15:17:57 +0000
Message-ID: <158349.r874050902@nixpkgs.nixlore.dev>
In-Reply-To: <158349@nixpkgs.nixlore.dev>
References: <158349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158349#pullrequestreview-874050902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried this commit on current `staging-next` and i686-linux, and it fails:
```
running install tests
/build /build/cchardet-2.1.7
rm: cannot remove '/build/testdata/th/tis-620.txt': No such file or directory
```
