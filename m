From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vscode: bump some extensions
Date: Wed, 26 Apr 2023 16:53:22 +0000
Message-ID: <227038.c1523752520@nixpkgs.nixlore.dev>
In-Reply-To: <227038@nixpkgs.nixlore.dev>
References: <227038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227038#issuecomment-1523752520
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous comment was rather a nit pick. If you manually tested that the language server has been fixed on your platform, I think that's good enough to merge.

I'd still set explicit meta.platforms. Also, I'd split the version update and the fix into separate commits. Otherwise LGTM

EDIT: oh well, part of the fix involves computing the hashes. Let's just keep it this way then
