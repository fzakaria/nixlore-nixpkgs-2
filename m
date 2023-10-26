From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to declaratively install LibreOffice extensions
Date: Thu, 26 Oct 2023 18:31:26 +0000
Message-ID: <235416.c1781644893@nixpkgs.nixlore.dev>
In-Reply-To: <235416@nixpkgs.nixlore.dev>
References: <235416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235416#issuecomment-1781644893
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small correction: I wasn't looking for a global solution in nixos or anything. I just wanted a more convenient way to add plugins. So basically something more convenient than overriding postInstall to copy those zip-archives into `$out/share/libreoffice/share/config`. 

Regarding purity: Yes, the plugins should be verified against a hash before being placed in the built derivation. However I have no idea of the specifics of the libreoffice ecosystem.
