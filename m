From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Sat, 31 Jul 2021 11:39:54 +0000
Message-ID: <132074.c890335418@nixpkgs.nixlore.dev>
In-Reply-To: <132074@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#issuecomment-890335418
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other sane drivers are packaged and built separately from sane (see epkowa for example) and then you are supposed to add them to sane with hardware.sane.extraBackends. Would it be possible to do this instead or is scanSnap too weird?
