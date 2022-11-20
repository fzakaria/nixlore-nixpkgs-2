From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.5.2 -> 3.6.0.1
Date: Sun, 20 Nov 2022 14:01:56 +0000
Message-ID: <201730.c1321141198@nixpkgs.nixlore.dev>
In-Reply-To: <201730@nixpkgs.nixlore.dev>
References: <201730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201730#issuecomment-1321141198
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the ofborg test failures of `test_tiff_read_multi_threaded_vsicurl` on macos. I also get these on macos 10.15, but note upstream appear to skip these on macos too: https://github.com/OSGeo/gdal/blob/ccc05bc95d73217e85117bea84efbfe6a7ac2e70/autotest/gcore/tiff_read.py#L4856

Would be nice if either upstream used a more universal mechanism to detect macos or maybe we just found a way to emulate it via this `gdaltest.is_travis_branch` mechanism.
