From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 18 Nov 2020 02:51:23 +0000
Message-ID: <102503.c729342388@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-729342388
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Ok. I've followed your suggestions regarding the custom toolchain/depending on on-device dynamic linker.

>  Build from scratch, statically linked, should be able to drop in
>  Build from scratch, dynamically linked, can use patchelf to replace libraries with pre-installed versions if desired.

Could you clarify how `patchelf` could be used to achieve this?
