From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cutefish dektop
Date: Sat, 09 Sep 2023 18:51:04 +0000
Message-ID: <131282.c1712577245@nixpkgs.nixlore.dev>
In-Reply-To: <131282@nixpkgs.nixlore.dev>
References: <131282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131282#issuecomment-1712577245
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tryed to update my branch to the latest cutefish (I didn't try the fork) on top of current nixpkgs master and it seems there have been breaking changes in KDE libs. Deprecated things that have been removed in KDE are still used by cutefish. Also cmake needs to be configured to use more recent c++ standards (at least c++20). After a quick look the fork also doesn't seem to be up to date.
