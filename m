From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sat, 15 Aug 2020 06:53:06 +0000
Message-ID: <95222.c674359089@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674359089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for ping.  I'm not sure I understand &ndash; have you ran into some issues?  There's tmpfiles spec that should ensure existence of all three.  The one for cache was added here as well to
>  \# Ensure correct ownership in case UID or GID changes.

because of ae74a0e27.  The other two didn't exist before that commit, so they weren't added in the same way.
