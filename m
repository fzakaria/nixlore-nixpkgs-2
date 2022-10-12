From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Wed, 12 Oct 2022 18:03:41 +0000
Message-ID: <195660.c1276547163@nixpkgs.nixlore.dev>
In-Reply-To: <195660@nixpkgs.nixlore.dev>
References: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660#issuecomment-1276547163
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: So `target` can be both a section and a child of section `subvolume`.
I think modifying the sorting order to other options -> `target` -> `subvolume` -> `volume` could fix it.

Generally it's better to make the whole `settings` typed. But maybe it would take much effort.
