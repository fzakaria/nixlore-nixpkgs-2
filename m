From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Mon, 10 May 2021 23:07:58 +0000
Message-ID: <121786.c837472176@nixpkgs.nixlore.dev>
In-Reply-To: <121786@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#issuecomment-837472176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ryantm will this cause issues with the automatic update if the version doesn't match the tag? If yes I prefer the solution from @06kellyjac

Yeah it will. It would require a custom update script which is not necessary.
