From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: honor systemdSupport
Date: Tue, 12 Apr 2022 04:25:55 +0000
Message-ID: <161015.c1095989937@nixpkgs.nixlore.dev>
In-Reply-To: <161015@nixpkgs.nixlore.dev>
References: <161015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161015#issuecomment-1095989937
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the `util-linux` <-> `systemd` cycle gets broken and the `pname` gets suffixed with `"Minimal"` was not very obvious.  I've made this clearer with an explicit `setPnameMinimal?false` parameter.
