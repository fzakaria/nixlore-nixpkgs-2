From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVE-20221017-0001: PolyMC appears to be compromised
Date: Mon, 17 Oct 2022 21:50:19 +0000
Message-ID: <196460.c1281538446@nixpkgs.nixlore.dev>
In-Reply-To: <196460@nixpkgs.nixlore.dev>
References: <196460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196460#issuecomment-1281538446
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using a metadata server will effectively make the launcher useless unless you already have instances created and don't intend to modify them. Since there doesn't seem to be any alternative meta-server other than the MultiMC one at the moment (afaik MultiMC is _not_ okay with other launchers and forks using their official meta, correct me if I am wrong), I will put up a PR marking the package vulnerable for the time being.
