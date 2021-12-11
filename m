From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix unclean shutdown due to sqlite error
Date: Sat, 11 Dec 2021 12:21:19 +0000
Message-ID: <150115.c991623928@nixpkgs.nixlore.dev>
In-Reply-To: <150115@nixpkgs.nixlore.dev>
References: <150115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150115#issuecomment-991623928
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out the pr and ran `$ nixos-rebuild -I nixpkgs=/path/to/nixpkgs switch`. There were a lot of warnings, but the SQL error on closing is gone indeed. Everything seems to work. I am not sure if this constitutes a review, but would like to lean more about the process of reviewing package fixes. Is there a guide somewhere?
