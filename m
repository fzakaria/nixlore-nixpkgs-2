From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nss on macOS
Date: Mon, 03 Aug 2020 19:48:25 +0000
Message-ID: <94587.c668209379@nixpkgs.nixlore.dev>
In-Reply-To: <94587@nixpkgs.nixlore.dev>
References: <94587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94587#issuecomment-668209379
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I thought we fixed darwin in #93534

That made it build - but the install name is relative to the executable without https://github.com/NixOS/nixpkgs/pull/94587/commits/d0468f86e8e0fa59f6ee8fa493d68abc61facd98.
