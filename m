From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmsman: 3.7.7 -> 3.8.0
Date: Thu, 20 Jan 2022 10:18:47 +0000
Message-ID: <152730.c1017321865@nixpkgs.nixlore.dev>
In-Reply-To: <152730@nixpkgs.nixlore.dev>
References: <152730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152730#issuecomment-1017321865
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream change looks good to me, ping me for a revert if there are any regressions.

Saw `While checking helm version: exec: "helm": executable file not found in $PATH` but it also appears in 3.7.7 so I assume that is expected (oh that is also reported in https://github.com/NixOS/nixpkgs/pull/143771#issuecomment-955200819).
