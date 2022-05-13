From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Fri, 13 May 2022 06:12:15 +0000
Message-ID: <147986.c1125691392@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1125691392
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura simply running the resulting binary under qemu-user is enough, also I tried watching video with firefox on a hifive unmatched a while ago. it was playing fine despite a little laggy (or a lot, in today's standard). Anyway riscv support is not part of this pr as it requires additional patching.
