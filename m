From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Sun, 04 Oct 2020 00:29:43 +0000
Message-ID: <98141.c703181307@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-703181307
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we were to revert the systemd bump, we would need to do it soon so that the staging cycle has enough time to propagate other failures. 

Looking at the issue thread, I don't see any mention of systemd; but rather rather just discussion around deprecated api's. It could be possible that reverting systemd may not even fix the issue. And systemd might have been just updated around the same time as the qt application bumps.
