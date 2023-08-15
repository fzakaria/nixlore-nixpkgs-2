From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: introduce a gdalMinimal variant with a smaller closure size
Date: Tue, 15 Aug 2023 14:08:45 +0000
Message-ID: <249220.c1678996841@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220#issuecomment-1678996841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a separate output for `bin` removes Python as runtime dependency for when it is used as library.

---

Seems like there is a cycle. I wasn't able to find the cause using grep though.
```
$ grep -R /nix/store/qx87y323m96rjfasb0k8mfvzx9wmlr36-gdal-3.7.1/bin /nix/store/qx87y323m96rjfasb0k8mfvzx9wmlr36-gdal-3.7.1
```
