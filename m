From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nilearn: 0.6.2 -> 0.7.0
Date: Mon, 23 Nov 2020 19:13:15 +0000
Message-ID: <104101.c732367836@nixpkgs.nixlore.dev>
In-Reply-To: <104101@nixpkgs.nixlore.dev>
References: <104101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104101#issuecomment-732367836
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 -- I have disabled the single failing test (`test_clean_confounds`) on all architectures as the upstream bug suggests it is quite possibly a numerical issue (https://github.com/nilearn/nilearn/issues/2608).
