From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Thu, 07 Jul 2022 07:15:19 +0000
Message-ID: <179396.c1177181163@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1177181163
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching problem is with block/bio.c, no idea why I didn't see that before.
Not sure how to properly work around this, but working on it.
