From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Thu, 24 Dec 2020 12:53:58 +0000
Message-ID: <107491.c750874724@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-750874724
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... that could work.

I think we should try to cover the majority of use cases (no section with the same name as a global key) and people who fall outside of this can continue to write their own solution (as is currently the situation). If we start getting too complicated it makes it harder for module authors.

My opinion isn't too strong, though.
