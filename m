From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sat, 10 Dec 2022 02:13:57 +0000
Message-ID: <175649.c1344980924@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1344980924
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i compared the logs and `diffoscope` of bash with `set -x` done in postPatch before and after this and there were no bad changes


not sure if `stdenv: detect the type of variable in {prepend,append}ToVar ` is a good idea but it can be reverted later
