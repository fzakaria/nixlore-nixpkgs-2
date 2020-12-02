From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Wed, 02 Dec 2020 16:22:52 +0000
Message-ID: <105651.c737338929@nixpkgs.nixlore.dev>
In-Reply-To: <105651@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#issuecomment-737338929
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not think it necessary to have an independent lxd-agent available for installation. lxd takes care of mounting it on the guest. It also may not be wise to have a different version of lxd than lxd-agent.
