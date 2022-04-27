From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 06:50:25 +0000
Message-ID: <170550.c1110610795@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1110610795
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this looks like a version mismatch and the steps described by @superherointj should help. The TS code has checks to see checksums and commit id of the rust library, and will error out if something unexpected.
