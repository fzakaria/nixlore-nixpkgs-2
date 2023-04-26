From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 21:34:30 +0000
Message-ID: <228196.r1402853804@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#pullrequestreview-1402853804
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cool! I tested this in a pure shell, and XeLaTeX works (Darwin x86-64). Great job. I find the hardcoded values in `makeFontsConf` slightly troubling, but if that's what Nixpkgs uses, then it's right to use it here as well.

However, always on Darwin, I am not able to use Lucida Grande. Probably because we are using fontconfig instead of the native solution, and we may have to improve on that. But this PR is only making things better, so let's start from here.

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
