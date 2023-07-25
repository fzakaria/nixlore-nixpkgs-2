From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Large binaries in the dev output of the linux kernel
Date: Tue, 25 Jul 2023 21:32:11 +0000
Message-ID: <240765.c1650590578@nixpkgs.nixlore.dev>
In-Reply-To: <240765@nixpkgs.nixlore.dev>
References: <240765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240765#issuecomment-1650590578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit, and its grandparent 7de3f08ce38aca9fddb5db7bcb7741fd389be9ef, have caused a great deal of suffering.

Unfortunately they were followed by a massive refactoring in f521f4613355f8628fe378dad4c41d3fd8886966.  Reverting anything prior to that commit is extremely labor-intensive.
