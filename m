From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Tue, 24 Aug 2021 14:16:45 +0000
Message-ID: <135557.c904683195@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-904683195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you should be able to define a pseudo-package that defines the service (i.e. creates the unit file "manually").
