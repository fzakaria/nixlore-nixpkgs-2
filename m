From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Tue, 07 Sep 2021 15:45:13 +0000
Message-ID: <136926.c914419870@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-914419870
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-config-native is an x86_64 executable though, I think that one should be used. And this worked with an older version of mesa, so I still think it's something that changed on mesa's side, not llvm's side. I'l try with the older mesa version to see if that builds with llvm_12 (with the patch I made to llvm).
