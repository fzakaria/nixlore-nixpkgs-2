From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: fix building with shaderc 2020.2
Date: Sat, 17 Oct 2020 13:13:56 +0000
Message-ID: <100818.r510984998@nixpkgs.nixlore.dev>
In-Reply-To: <100818@nixpkgs.nixlore.dev>
References: <100818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100818#pullrequestreview-510984998
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Interesting, seems like shaderc/glslang updates can cause quite a mess... :o (not sure if we reverted glslang or they broke their API again to revert the original breakage...)

Anyway, thanks for the fix! :heart:

Reviewed-by: primeos <primeos@users.noreply.github.com>
