From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.azure*: bump
Date: Fri, 21 May 2021 22:29:01 +0000
Message-ID: <123865.c846293096@nixpkgs.nixlore.dev>
In-Reply-To: <123865@nixpkgs.nixlore.dev>
References: <123865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123865#issuecomment-846293096
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer would be nice if you would remove the unused inputs.

problem is that some of the packages get overriden to previous versions by azure-cli. So it's hard to know which ones no longer need them in both cases.

Once they are done migrating to "azure-mgmt 2.0", I'lll remove the old inputs.
