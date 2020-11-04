From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Wed, 04 Nov 2020 00:59:00 +0000
Message-ID: <97497.c721453683@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-721453683
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have WIP branch for bazel_git with 3.7.0+ https://github.com/divanorama/nixpkgs/commits/bazel_git
bazel 3.8.0 should only happen in ~1month, we should be able to use that version in nixpkgs then.
It may be possible to make 3.4..3.7 compilable with nix, hopefully it amounts to just manually pinning boringssl and skylib dependencies, but still some work to do.
nixpkgs.bazelisk isn't functional
There also are some docker images, which may be an option
https://console.cloud.google.com/gcr/images/cloud-marketplace/GLOBAL/google/bazel?gcrImageListsize=30
or
https://github.com/GoogleCloudPlatform/cloud-builders/tree/master/bazel
