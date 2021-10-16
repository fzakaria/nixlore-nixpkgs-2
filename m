From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Sat, 16 Oct 2021 09:01:11 +0000
Message-ID: <141242.c944884151@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-944884151
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `qemuSwtpm` is a good name for the option. Maybe a name such as `enableTPM` or `tpmSupport` would be better. Does anyone have any better suggestions?
