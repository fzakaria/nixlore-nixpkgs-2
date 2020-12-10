From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.32-10 -> 2.32-24
Date: Thu, 10 Dec 2020 03:53:31 +0000
Message-ID: <106324.c742221670@nixpkgs.nixlore.dev>
In-Reply-To: <106324@nixpkgs.nixlore.dev>
References: <106324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106324#issuecomment-742221670
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @FRidh:
I rebuilt my personal system with this.
Notably optimizes memcpy for AMD Zen architecture, addresses the regression problem on AMD Zen architectures, and fixes a performance loss of 400 to 500% due to a failure to use nontemporal stores.
