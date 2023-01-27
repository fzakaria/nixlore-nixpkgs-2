From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yaramod: init at 3.12.2
Date: Fri, 27 Jan 2023 02:58:05 +0000
Message-ID: <211504.c1405956478@nixpkgs.nixlore.dev>
In-Reply-To: <211504@nixpkgs.nixlore.dev>
References: <211504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211504#issuecomment-1405956478
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dotlambda, what do you think about the current version?

I'll add once again that my preference would be to use vendored dependencies (to reduce the maintanance overhead when they are updated in the project - they are pinned to specific version and the project doesn't work with the version we have in nixpkgs).

Nevertheless, I've removed vendored deps as suggested. Let me know if you see anything else that can be improved.
