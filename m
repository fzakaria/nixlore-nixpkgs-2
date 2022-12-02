From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Fri, 02 Dec 2022 06:36:29 +0000
Message-ID: <163117.c1334821480@nixpkgs.nixlore.dev>
In-Reply-To: <163117@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#issuecomment-1334821480
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After disabling sanitizers when cross compiling, the tests now pass on aarch64, I would assume it to be some weird interaction between our cc-wrapper and qemu-user.
