From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Tue, 20 Dec 2022 12:09:13 +0000
Message-ID: <204145.c1359267002@nixpkgs.nixlore.dev>
In-Reply-To: <204145@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#issuecomment-1359267002
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the code required for old versions which would require additional wrapping as the oldest version is now `1.0.021671` (the `backup` flavor).

https://github.com/NixOS/nixpkgs/blob/de1cee756881e5a09d061cbc89ecc106b0448702/pkgs/development/tools/azure-static-sites-client/default.nix#L27
