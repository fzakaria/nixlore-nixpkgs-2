From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozart: use llvmPackages_8 instead of llvmPackages_5
Date: Tue, 04 Apr 2023 13:04:54 +0000
Message-ID: <224639.c1495937727@nixpkgs.nixlore.dev>
In-Reply-To: <224639@nixpkgs.nixlore.dev>
References: <224639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224639#issuecomment-1495937727
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Thanks so much for having a look at this one. I pushed a commit that simplifies everything ;-). That old llvm _has_ to be llvm4, but the sources we fetch are preprocessed, and do not need that build step anymore. 

- [X] Built and tested on x86_64-linux
