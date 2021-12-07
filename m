From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmv/13/compiler-rt: fix cross for armv7l
Date: Tue, 07 Dec 2021 18:47:20 +0000
Message-ID: <149246.c988180707@nixpkgs.nixlore.dev>
In-Reply-To: <149246@nixpkgs.nixlore.dev>
References: <149246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149246#issuecomment-988180707
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also https://github.com/NixOS/nixpkgs/pull/148602 . Looks like this patch is missing one of the fixes (`+set(armv7l_SOURCES ${arm_SOURCES})`).
