From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sat, 22 May 2021 11:35:29 +0000
Message-ID: <123989.c846395356@nixpkgs.nixlore.dev>
In-Reply-To: <123989@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-846395356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! It works now. After compiling glibc from source I could pin-point the assertion that broke the execution.
