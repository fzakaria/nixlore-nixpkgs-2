From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Mon, 07 Feb 2022 20:37:59 +0000
Message-ID: <158025.c1031897577@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1031897577
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. How could one make a test for this, like the https://github.com/NixOS/nixpkgs/pull/158027 @primeos?

Home Manager is separate from Nixpkgs / NixOS so I don't see that happening (technically/theoretically, it should be possible with enough effort).

> 2. Should I close this issue and re-open it with Home-Manager?

Yes, IMO it's an Home Manager issue then. Or at least it should be first further analyzed/debugged there (I'm not familiar with it so I cannot help with that anyway).

> I have no idea where to go from here.

Someone who's affected by this issue needs to figure out what's going wrong (and if Nixpkgs changes are required).
