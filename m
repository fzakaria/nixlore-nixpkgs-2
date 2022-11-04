From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0-2172-g238b6df60 -> 0.0-2472-ga80124e1
Date: Fri, 04 Nov 2022 00:39:26 +0000
Message-ID: <197054.c1302825950@nixpkgs.nixlore.dev>
In-Reply-To: <197054@nixpkgs.nixlore.dev>
References: <197054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197054#issuecomment-1302825950
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the output derivation problem by using a conditionally different sha256 for x86 and aarch64.
