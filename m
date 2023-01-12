From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 02:11:19 +0000
Message-ID: <210112.c1379723044@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379723044
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you propose changing (or at least make a note that it could be changed in the future) glibc to need libgcc_s in fewer circumstances, i.e. those which are unlikely to be encountered in real-world code? What about for older versions?

That would be nice.  But the politicking required to get it merged is not something I have time for.  It would also be nice if they had not deleted the old implementation that did not need `libgcc_s`.
