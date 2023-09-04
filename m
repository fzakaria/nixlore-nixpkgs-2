From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains JECF aarch64 linux
Date: Mon, 04 Sep 2023 19:26:56 +0000
Message-ID: <250152.c1705641445@nixpkgs.nixlore.dev>
In-Reply-To: <250152@nixpkgs.nixlore.dev>
References: <250152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250152#issuecomment-1705641445
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits/PR title should have the attr path of the package as prefix, eg jetbrains.jdk:  or jetbrains.jcef: 

Tested on x86_64 and aarch64 boxes. aarch64 this gets jetbrains.jdk and jetbrains.jcef to build, didn't previously.
