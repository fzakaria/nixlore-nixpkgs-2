From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Sun, 14 May 2023 08:54:35 +0000
Message-ID: <230888.c1546845474@nixpkgs.nixlore.dev>
In-Reply-To: <230888@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#issuecomment-1546845474
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release notes currently say: ``If your database is external, simply set [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) to `false`.``

This is no longer needed AFAIU, so it should go.
