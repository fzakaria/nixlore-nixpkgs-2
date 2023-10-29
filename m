From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 29 Oct 2023 08:58:29 +0000
Message-ID: <255688.c1784039309@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1784039309
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging LGTM now, with a few more nits on the overall process:

- please don't move tags around - you've retagged 0.2.0 on your upstream repo when incorporating these changes, which is fine for now, but will cause issues if you move tags after they're included in nixpkgs proper.
- a test would be nice to have, even if it's just something that verifies that `yunfaavatar --help` runs
- your application doesn't actually implement `--help` (or really any args handling, as far as I could see)
