From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: wait for network-online.target
Date: Sat, 23 Sep 2023 13:19:46 +0000
Message-ID: <256762.c1732317160@nixpkgs.nixlore.dev>
In-Reply-To: <256762@nixpkgs.nixlore.dev>
References: <256762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256762#issuecomment-1732317160
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, apart from `after`, we should also add a `want` dependency, per https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
