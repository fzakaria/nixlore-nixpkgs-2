From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc810x: remove obsolete overrides (1/x)
Date: Thu, 02 Jul 2020 01:30:04 +0000
Message-ID: <91945.c652726946@nixpkgs.nixlore.dev>
In-Reply-To: <91945@nixpkgs.nixlore.dev>
References: <91945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91945#issuecomment-652726946
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svmhdvn Ah, it looks like `base-noprelude` is failing to compile here.  Maybe this `doJailbreak` is still needed?
