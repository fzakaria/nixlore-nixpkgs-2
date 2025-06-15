From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (btrfsmaintenance) Btrfs maintenance toolbox
Date: Sun, 15 Jun 2025 17:03:40 +0000
Message-ID: <217983.c2974274936@nixpkgs.nixlore.dev>
In-Reply-To: <217983@nixpkgs.nixlore.dev>
References: <217983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217983#issuecomment-2974274936
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we don't actually need (nor want) the python script in here? AFAICT it is only used for SUSE because it is a zypper plugin. In that case this should be fairly trivial since the remainder is all bash scripts.
