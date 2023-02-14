From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blockers for dropping the unsupported LibreSSL 3.4
Date: Tue, 14 Feb 2023 00:50:08 +0000
Message-ID: <216207.c1428930296@nixpkgs.nixlore.dev>
In-Reply-To: <216207@nixpkgs.nixlore.dev>
References: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207#issuecomment-1428930296
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can drop this. #214663 uses their bundled OpenSSL and drops the dependency since it's incompatible with even this LibreSSL version. It's about to merge.
