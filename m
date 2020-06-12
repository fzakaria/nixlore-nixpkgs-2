From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: don't use optimizations on Darwin
Date: Fri, 12 Jun 2020 09:36:25 +0000
Message-ID: <90174.c643177748@nixpkgs.nixlore.dev>
In-Reply-To: <90174@nixpkgs.nixlore.dev>
References: <90174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90174#issuecomment-643177748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure seems unrelated (OOM killer, perhaps).  Let me try again:
@GrahamcOfBorg build python3
