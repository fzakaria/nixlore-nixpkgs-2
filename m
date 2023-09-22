From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Fri, 22 Sep 2023 07:35:59 +0000
Message-ID: <253418.c1730947395@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-1730947395
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- @kgreunke I've merged the revert for now, but it would be really great if you could test what's supposedly the actual [fix](https://lore.kernel.org/lkml/37b1afb997f14946a8784c73d1f9a4f5@realtek.com/) and send them a Tested-by if it works for you.
