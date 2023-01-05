From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: use `mkPackageOptionMD`
Date: Thu, 05 Jan 2023 19:16:59 +0000
Message-ID: <209199.c1372629269@nixpkgs.nixlore.dev>
In-Reply-To: <209199@nixpkgs.nixlore.dev>
References: <209199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209199#issuecomment-1372629269
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's because the workflow builds with `--arg configuration '{ documentation.nixos.options.allowDocBook = false; }' `.
