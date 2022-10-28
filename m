From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.85.0 -> 7.86.0
Date: Fri, 28 Oct 2022 08:45:29 +0000
Message-ID: <197843.c1294712348@nixpkgs.nixlore.dev>
In-Reply-To: <197843@nixpkgs.nixlore.dev>
References: <197843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197843#issuecomment-1294712348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor issue: this will break `curlHTTP3` build.  By the log it apparently needs ngtcp2 v0.10.0 (released 10 days ago!) /cc maintainer @Izorkin

I'll consider that non-blocking for merge to staging.  Security issues are getting fixed.
