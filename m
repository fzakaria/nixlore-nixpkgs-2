From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 14:47:03 +0000
Message-ID: <240333.c1634379066@nixpkgs.nixlore.dev>
In-Reply-To: <240333@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1634379066
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated this for TensorFlow 2.13.0 and fixed the remaining issues I had written down.

This should be ready for reviews now.

The one change that I think is probably necessary for a merge is fixing or removing the cross-compilation stuff described [above](https://github.com/NixOS/nixpkgs/pull/240333#issuecomment-1625468864) since I am not familiar with and therefore have a bad feeling about using `buildPackages`.
