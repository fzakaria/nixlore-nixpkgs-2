From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] GitHub runner 2.302.0
Date: Mon, 20 Feb 2023 19:46:43 +0000
Message-ID: <216582.c1437483046@nixpkgs.nixlore.dev>
In-Reply-To: <216582@nixpkgs.nixlore.dev>
References: <216582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216582#issuecomment-1437483046
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update needs dotnet 6.0.405, currently it is 6.0.403 on `release-22.11`.  Automatic backport of 6.0.405 failed in #206767.  However, we spoof the version requirement, the value to replace just needs updating.

There has been another update since this backport, update to the latest is in #217351
