From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit_9: fix vector intrinsic compiler errors
Date: Mon, 12 Apr 2021 22:35:11 +0000
Message-ID: <107131.c818287424@nixpkgs.nixlore.dev>
In-Reply-To: <107131@nixpkgs.nixlore.dev>
References: <107131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107131#issuecomment-818287424
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can actually repro without a GPU at all as it's a build-time issue. But yeah, maybe we should just drop cuda <= 9 and avoid this entirely.
