From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 17 Feb 2023 09:00:33 +0000
Message-ID: <169116.c1434336296@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1434336296
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > […] Can I just throw in a warning or something about this and call it a day? Or do we want an actual solution for this option, especially considering the present version of this branch is in conflict with the default of the nixos option?
> 
> Fwiw I manage a system where there is a separate interface for "management traffic" (LUKS pw) during stage 1 that's brought down before switching to stage 2. I would certainly like not having to plug in a bespoke systemd service in stage 1.

I think it should be fine to throw a warning, and document how to add a small systemd unit to initrd to bring the interface down. It's an uncommon enough usecase.
