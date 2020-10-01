From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake gets rebuilt for cross because of run-time dependency on pkg-config
Date: Thu, 01 Oct 2020 21:07:59 +0000
Message-ID: <99325.c702398606@nixpkgs.nixlore.dev>
In-Reply-To: <99325@nixpkgs.nixlore.dev>
References: <99325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99325#issuecomment-702398606
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only made some dependencies optional at some point to reduce the number of things needed to bootstrap. What's the issue exactly? If you mean moving pkgconfig to nativeBuildInputs then that sounds fine to me.
