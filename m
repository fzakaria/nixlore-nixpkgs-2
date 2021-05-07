From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Fri, 07 May 2021 19:20:25 +0000
Message-ID: <121767.c834714572@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-834714572
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @symphorien I think this would break too much stuff for people who have come to depend on this package.

I suppose marking the kernel versions which result in data loss can be a good middle ground. The release notes can tell people to add allowBroken to their config until they update to a newer version.
