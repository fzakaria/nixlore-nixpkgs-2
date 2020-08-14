From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Fri, 14 Aug 2020 12:25:26 +0000
Message-ID: <95360.c674049241@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#issuecomment-674049241
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to master.  I thought it would have more dependencies than it did...

I just did a quick test with bwrap, and it seems to have the same problem with ctrl-c.  I'll set up a test and investigate a bit.
