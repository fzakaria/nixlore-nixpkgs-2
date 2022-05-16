From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Mon, 16 May 2022 21:57:39 +0000
Message-ID: <167195.c1128177364@nixpkgs.nixlore.dev>
In-Reply-To: <167195@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#issuecomment-1128177364
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will rebase it onto #172782's HEAD.

Using GCC10 seems easier, but 3/4 of errors are fixed quite easily and perhaps will not be necessary when lsquic/boringssl will be updated. I think it's nicer to avoid multiple GCC versions.
