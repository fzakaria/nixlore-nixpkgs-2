From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Sun, 12 Dec 2021 03:25:45 +0000
Message-ID: <150360.c991828353@nixpkgs.nixlore.dev>
In-Reply-To: <150360@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#issuecomment-991828353
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea looks good to me. I'm getting confused by that `''`
To my eye that looks like it would end the string in the wrong place rather than just adding the raw `${cmdline}` in the right spot. Am I missing something?
