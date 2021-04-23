From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.httplib2: allow local networking on darwin
Date: Fri, 23 Apr 2021 07:02:03 +0000
Message-ID: <120201.c825439466@nixpkgs.nixlore.dev>
In-Reply-To: <120201@nixpkgs.nixlore.dev>
References: <120201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120201#issuecomment-825439466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid it still doesn't work on our Hydra: https://hydra.nixos.org/build/141769972

EDIT: or more precisely, it built there before this merge (thanks to tests being disabled on darwin) but got broken now.
