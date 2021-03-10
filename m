From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Handle template overrides
Date: Wed, 10 Mar 2021 20:54:14 +0000
Message-ID: <115549.c796088370@nixpkgs.nixlore.dev>
In-Reply-To: <115549@nixpkgs.nixlore.dev>
References: <115549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115549#issuecomment-796088370
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I was looking for exactly this for something similar.

Can you add this to a NixOS test?

Edit: You might want to observe the side effect instead of using `wait_for_unit` if the unit under test is a oneshot unit due to https://github.com/NixOS/nixpkgs/issues/62155.
