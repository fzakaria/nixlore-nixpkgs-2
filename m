From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sun, 08 May 2022 02:20:24 +0000
Message-ID: <171976.c1120335868@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120335868
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess fixing the problem right now does not seem to be an option. So, the viable options in more detail:
1. Recommend installing another CJK font that isn't variable for these old applications, e.g. Source Han that still uses the TTC
2. Revert Noto CJK to the TTC version, wait until Discord updates their version of Electron (could take months). Optionally package the variable font as a separate version `noto-fonts-cjk-vf`
3. Package the TTC version of Noto CJK as a separate version `noto-fonts-cjk-ttc`

Votes?
