From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: build with vendored xxhash for now
Date: Wed, 15 Jun 2022 12:02:47 +0000
Message-ID: <177750.c1156384851@nixpkgs.nixlore.dev>
In-Reply-To: <177750@nixpkgs.nixlore.dev>
References: <177750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177750#issuecomment-1156384851
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's actually xxhash that's broken, technically (see https://github.com/NixOS/nixpkgs/pull/163279#issuecomment-1156384190), but this is probably an OK workaround to avoid a world rebuild.
