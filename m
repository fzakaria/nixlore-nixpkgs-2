From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toppler: fix darwin build
Date: Wed, 26 May 2021 16:19:37 +0000
Message-ID: <124453.c848911796@nixpkgs.nixlore.dev>
In-Reply-To: <124453@nixpkgs.nixlore.dev>
References: <124453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124453#issuecomment-848911796
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a comment about it in the code or at least in the commit message

I added a comment.

> Hmm, I wonder if we should just mark it as broken then

In a similar PR #124455, it looks like someone got an SDL1 app running on an older macOS (10.13), which we still support. So maybe it does work, but is broken on newer macOS? I currently don't have the means to check.
