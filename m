From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: add setup-hook for unpacking .deb files
Date: Mon, 10 Apr 2023 19:18:22 +0000
Message-ID: <225504.c1502206336@nixpkgs.nixlore.dev>
In-Reply-To: <225504@nixpkgs.nixlore.dev>
References: <225504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225504#issuecomment-1502206336
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started converting packages to use the hook, but I'm still not sure they should be moved from `fetchurl` to `fetchzip`. Is there any difference in this situation?
