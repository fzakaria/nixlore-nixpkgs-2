From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Mon, 02 Oct 2023 05:50:14 +0000
Message-ID: <258462.c1742431071@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1742431071
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On than revert the policy seems to be at least 1 release between stages of deprecation.

https://github.com/NixOS/nixpkgs/issues/195702

> Deprecation first needs a warning, then an error, then a removal, each of which separated by at least one release if not more.

So all of these throws should already be in 23.05 and could be removed for 23.11.
