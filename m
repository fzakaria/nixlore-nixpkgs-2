From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rehex: 0.64.0 -> 0.65.0
Date: Sun, 13 Dec 2026 20:24:42 +0000
Message-ID: <599730.r6322001691@nixpkgs.nixlore.dev>
In-Reply-To: <599730@nixpkgs.nixlore.dev>
References: <599730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599730#pullrequestreview-6322001691
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The darwin issue looks mostly harmless, upstream adds a warning when not using a Darwin bundle (which is never the case for us): https://github.com/solemnwarning/rehex/blob/1c2f0a9d821e00cef712b18bc88efc8b01b2b276/src/AppTestable.cpp#L68-L81

Reviewed-by: wegank <wegank@users.noreply.github.com>
