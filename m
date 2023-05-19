From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: run tests depending on the platform features
Date: Fri, 19 May 2023 11:47:27 +0000
Message-ID: <230923.c1554453934@nixpkgs.nixlore.dev>
In-Reply-To: <230923@nixpkgs.nixlore.dev>
References: <230923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230923#issuecomment-1554453934
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that tests will only be run on x86_64 if the architecture is overridden, which is an exotic configuration.  But it seems like the right thing to do here.
