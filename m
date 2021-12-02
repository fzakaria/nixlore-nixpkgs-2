From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Thu, 02 Dec 2021 14:16:30 +0000
Message-ID: <146401.c984667135@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-984667135
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point:
With my graphics chip `VGA compatible controller: Intel Corporation Haswell-ULT Integrated Graphics Controller (rev 0b)` (also known as *Intel® HD-Grafik 4400*), tor-browser crashes with `useHardenedMalloc = true;` but works fine with `useHardenedMalloc = false;`.
