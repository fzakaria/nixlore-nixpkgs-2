From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 21 Dec 2020 22:01:21 +0000
Message-ID: <105439.c749220891@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749220891
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the old commit to mark bazel_3 as broken on darwin. Sorry for the confusion!

BTW, I would really prefer fixing this on darwin than marking it as broken. Whatever I tried, either it failed finding standard header files, or it ran into the linker issue...
