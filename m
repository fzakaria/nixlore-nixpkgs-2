From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos xfce: fix eval by avoiding package alias
Date: Wed, 04 May 2022 21:28:35 +0000
Message-ID: <171574.c1117954327@nixpkgs.nixlore.dev>
In-Reply-To: <171574@nixpkgs.nixlore.dev>
References: <171574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171574#issuecomment-1117954327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fits all the other networkmanager plugins and it does not really matter that it is technically another project, it's just confusing if it uses a different naming scheme.

IMO it is more confusing when the upstream project name is different from the package name.

> Naming discussions can take forever, so my call is to fix eval right now and later decide how to name networkmanager things.

Right, which is why I suggested revert so that the discussion can happen at their own pace.
