From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sat, 17 Sep 2022 14:10:23 +0000
Message-ID: <108984.c1250078337@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1250078337
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, after investigating this further it looks like the real issue was due to me being on an old version of macOS (12.0.1) and setting `highmem=off` is an undesirable solution (because it limits you to a smaller address space).  Upgrading macOS to 12.4 or newer fixes the kernel protection failure.
