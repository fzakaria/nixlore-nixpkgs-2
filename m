From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Mon, 29 Nov 2021 03:08:18 +0000
Message-ID: <147786.c981249582@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-981249582
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should probably have more patching since asusctl tries to edit config files ([example](https://gitlab.com/asus-linux/asusctl/-/blob/ab195e1d84021fb250fe4198fcab63244df1bc69/daemon/src/ctrl_anime/config.rs#L142))

would be nice to have a module as well
