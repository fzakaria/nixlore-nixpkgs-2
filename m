From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Sun, 07 Mar 2021 14:07:24 +0000
Message-ID: <112647.c792284937@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-792284937
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   >  I wonder if we should make explicitely specifying wether a user is system or normal mandatory (by not providing a default value to the option).

> That would be great for Nixpkgs IMO (I assume isSystemUser should always be true for Nixpkgs modules but since the default is false this is currently pretty error-prone). And since isNormalUser sets isSystemUser to false this might not even require that many changes outside of Nixpkgs, at least for normal user configurations (out-of-tree NixOS modules would likely still be impacted).

I implemented this in #115332 but by requesting users to be explicit instead of changing the default.
