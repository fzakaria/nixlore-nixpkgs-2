From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: disable systemd-oomd when enableUnifiedCgroupHierarchy is false
Date: Mon, 05 Dec 2022 22:42:07 +0000
Message-ID: <203596.c1338279418@nixpkgs.nixlore.dev>
In-Reply-To: <203596@nixpkgs.nixlore.dev>
References: <203596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203596#issuecomment-1338279418
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj: I see your point. I think I opted for this solution because it keeps user config more stable. (No need to have conditional on nixpkgs version.) But I wouldn't object to an assert.

Related: I think the fact that `virtualisation.lxd` disables cgroupsv2 is also unexpected, we might want to revisit that (ref 30ccbe8eec38870db7fc6d1e7c173e92fb835c96, cc @Patryk27).
