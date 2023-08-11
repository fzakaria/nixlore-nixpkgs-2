From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 9.1 -> 9.3 and re-enable hole seeking on Darwin
Date: Fri, 11 Aug 2023 16:28:58 +0000
Message-ID: <222314.c1675056578@nixpkgs.nixlore.dev>
In-Reply-To: <222314@nixpkgs.nixlore.dev>
References: <222314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222314#issuecomment-1675056578
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have caused a regression in `cp` with older kernels with a problematic `copy_file_range` call. A fix is mentioned in the latest changelogs: https://github.com/coreutils/coreutils/commit/3621d51c9d7afd87c092abb1db32188ce0d1023d
