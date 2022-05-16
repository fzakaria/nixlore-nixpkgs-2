From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Librewolf build is broken
Date: Mon, 16 May 2022 06:47:56 +0000
Message-ID: <173129.c1127286890@nixpkgs.nixlore.dev>
In-Reply-To: <173129@nixpkgs.nixlore.dev>
References: <173129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173129#issuecomment-1127286890
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's related to a373324120a271fdbff202b61895e06aecf98923. I'm guessing the crash reporter symbols aren't generated because we disable the crash reporter. Running some tests to confirm.
