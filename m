From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: build with Go 1.18 instead of 1.17
Date: Tue, 04 Oct 2022 22:14:03 +0000
Message-ID: <194495.c1267638078@nixpkgs.nixlore.dev>
In-Reply-To: <194495@nixpkgs.nixlore.dev>
References: <194495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194495#issuecomment-1267638078
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failures is why it was pinned to 1.17. https://github.com/NixOS/nixpkgs/pull/185896

cc @knl 

Can we update to 1.10 or 1.9? Otherwise will need to patch it or mark it as broken when we remove 1.17.
