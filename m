From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit_9: fix vector intrinsic compiler errors
Date: Tue, 13 Apr 2021 07:33:18 +0000
Message-ID: <107131.c818513331@nixpkgs.nixlore.dev>
In-Reply-To: <107131@nixpkgs.nixlore.dev>
References: <107131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107131#issuecomment-818513331
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can actually repro without a GPU at all as it's a build-time issue. But yeah, maybe we should just drop cuda <= 9 and avoid this entirely.

Sure, but I think in such cases it's also good to test that the built artifact actually works. (I wouldn't expect differently, since these are renamings.)
