From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 21.06.1 -> 22.01.0
Date: Thu, 09 Dec 2021 21:20:15 +0000
Message-ID: <149570.c990268015@nixpkgs.nixlore.dev>
In-Reply-To: <149570@nixpkgs.nixlore.dev>
References: <149570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149570#issuecomment-990268015
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success.

```
  patches = [
    (fetchpatch {
      name = "poppler-2.10-fix.part-1.patch";
      url = "https://github.com/OSGeo/gdal/commit/9c09870e374ca21d558101af3f4c09a6164fdfc3.patch";
      sha256 = "0dmf0jy7rniw7j4g5bwypwangbfxqvix03ydls4fw9nv94q6mrpz";
      stripLen = 1;
    })
    (fetchpatch {
      name = "poppler-2.10-fix.part-2.patch";
      url = "https://github.com/OSGeo/gdal/commit/53f969c9c287e4893ff8d9f97ddd1cb25c32dfb4.patch";
      sha256 = "1y43sqaxjx9sy18jryslifdmnwbhbhawn25gwx89nn4z46ighz4j";
      stripLen = 1;
    })
  ];
```

in case that saves anyone any time.
