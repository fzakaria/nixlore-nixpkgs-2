From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 14:07:21 +0000
Message-ID: <108746.c757224704@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757224704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (more) complete story here is that systemd 247(.0) never landed in unstable, so users who strictly use the nixos-unstable channel should never see this issue. Only users who build from latest master git had this issue so far.
