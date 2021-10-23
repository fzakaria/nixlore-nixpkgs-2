From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Sat, 23 Oct 2021 09:32:34 +0000
Message-ID: <101471.r787375980@nixpkgs.nixlore.dev>
In-Reply-To: <101471@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#pullrequestreview-787375980
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the numeric version comparison in the patch is technically wrong (1.100 < 1.12), but it's unlikely that this will be a problem in practice. If anyone has the necessary accounts and experience with KDE contributions it might be a somewhat low hanging fruit to improve this.

This should be good to go for now. It seems like this issue has already existed for quite a while. Thank you!

Reviewed-by: timokau <timokau@users.noreply.github.com>
