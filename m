From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Thu, 22 Apr 2021 05:36:28 +0000
Message-ID: <120141.c824552476@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-824552476
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I wanted to prevent a rebuild, but that obviously makes no sense.
I now included a patch for nix that just changes the defaults of the experimental-features option in globals.hh
