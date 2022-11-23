From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyuv: fix libyuv.so not linking against libjpeg
Date: Wed, 23 Nov 2022 09:35:57 +0000
Message-ID: <201857.c1324776290@nixpkgs.nixlore.dev>
In-Reply-To: <201857@nixpkgs.nixlore.dev>
References: <201857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201857#issuecomment-1324776290
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `gerrit` is a bit odd. Let's try upstreaming it as https://chromium-review.googlesource.com/c/libyuv/libyuv/+/4050883

`git push https://chromium-review.googlesource.com/libyuv/libyuv main:refs/for/main` was enough to create the PR.
