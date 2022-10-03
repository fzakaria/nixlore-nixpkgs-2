From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Mon, 03 Oct 2022 11:38:58 +0000
Message-ID: <193081.c1265314460@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1265314460
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in portable images, the units need to be copied to either /etc/systemd/system or /usr/lib/systemd/system (I chose the first one) in order for portabled to find them (and extract them).

that's why I explicitly specify `units = [ … list of derivations … ];` and then copy them.

can I get the units of `step-ca` as derivations?
