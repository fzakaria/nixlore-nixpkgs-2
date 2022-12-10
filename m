From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Sat, 10 Dec 2022 16:01:07 +0000
Message-ID: <203304.c1345294528@nixpkgs.nixlore.dev>
In-Reply-To: <203304@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#issuecomment-1345294528
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. Indeed, the upstream mixes a few weird things into the source (Java and JNI libs) and the build system structure appears to me a bit confusing.

Instead of marking the package x86_64-linux only, may it be preferrable to mark it as broken on non-x86_64-linux?
