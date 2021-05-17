From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 17 May 2021 18:04:55 +0000
Message-ID: <122158.c842524953@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#issuecomment-842524953
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Should it be this way?
> > 
> > 
> > Looks good. The issue is in workspaces where crates are not top-level directories. I have it building now, but I need to clean up the changes.
> 
> @andir this should work now. For crates from workspaces `cargo metadata` is now used to find the correct path of the crate within the workspace.

Thanks! Looks better. I'll try a few more projects to see if I can find any more obvious errors.
