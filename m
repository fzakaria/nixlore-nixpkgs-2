From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_21: fix cross-compiling other packages
Date: Fri, 22 Sep 2023 19:25:46 +0000
Message-ID: <256505.c1731935611@nixpkgs.nixlore.dev>
In-Reply-To: <256505@nixpkgs.nixlore.dev>
References: <256505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256505#issuecomment-1731935611
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m currently working on decoupling Go package and build infrastructure so that the latter does not depend on the former. That is, `*Platform`s will contain `goPlatform.{GOOS,GOARCH,etc}`. This should make reviewing this change easier since changing the package implementation details would not affect `buildGo{Package,Module}`.

I’ll make a separate PR once it’s ready.
