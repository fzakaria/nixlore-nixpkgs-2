From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: support cross compile
Date: Sun, 01 May 2022 07:24:18 +0000
Message-ID: <170979.c1114157374@nixpkgs.nixlore.dev>
In-Reply-To: <170979@nixpkgs.nixlore.dev>
References: <170979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170979#issuecomment-1114157374
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't adding sqlite to nativeBuildInputs help?

I tried that out, and it didn't work. It still tries to execute the binary from the hostPlatform during build.
