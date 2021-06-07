From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Mon, 07 Jun 2021 20:22:19 +0000
Message-ID: <124019.c856228888@nixpkgs.nixlore.dev>
In-Reply-To: <124019@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#issuecomment-856228888
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If unscd doesn't load external nss modules properly, there's no point in using it. I can just disable nscd entirely to have a similar result.
