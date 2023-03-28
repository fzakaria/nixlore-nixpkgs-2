From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmms: Add support for Carla
Date: Tue, 28 Mar 2023 22:06:51 +0000
Message-ID: <223103.c1487653532@nixpkgs.nixlore.dev>
In-Reply-To: <223103@nixpkgs.nixlore.dev>
References: <223103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223103#issuecomment-1487653532
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the upstream issue: https://github.com/LMMS/lmms/issues/6395
And here is the corresponding patch: https://github.com/LMMS/lmms/pull/6403
Could you apply it with `fetchfatch`? (https://github.com/LMMS/lmms/commit/3518d307f47c79db06bd0e9430f39b91488673dc.patch)
Fixes with `sed` are difficult to maintain, it is hard to know when they become obsolete.
