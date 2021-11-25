From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] synology-drive-client: merge with "synology-drive"
Date: Thu, 25 Nov 2021 11:35:28 +0000
Message-ID: <147099.c979128372@nixpkgs.nixlore.dev>
In-Reply-To: <147099@nixpkgs.nixlore.dev>
References: <147099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147099#issuecomment-979128372
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i guess having both `synology-drive` and `synology-drive-client` could be misleading. user may think the one without `-client` is the server?

You could also have an alias of the form `throw "synology-drive-client has been superseded by synology-drive"`. Then users that have `synology-drive-client` installed know how to fix their config when the upgrade happens
