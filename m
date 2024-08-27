From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collectd cannot be installed on non x86_64-linux because of xen
Date: Tue, 27 Aug 2024 16:04:55 +0000
Message-ID: <148961.c2312968641@nixpkgs.nixlore.dev>
In-Reply-To: <148961@nixpkgs.nixlore.dev>
References: <148961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148961#issuecomment-2312968641
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was resolved a while ago. The `xencpu` plugin for `collectd` has been disabled in #157292.

If anyone has interest in re-adding it for x86_64 now that Xen is maintained, let me know by opening a new issue.
