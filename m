From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 22.04.0 -> 22.04.1
Date: Thu, 19 May 2022 15:09:42 +0000
Message-ID: <172733.c1131849637@nixpkgs.nixlore.dev>
In-Reply-To: <172733@nixpkgs.nixlore.dev>
References: <172733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172733#issuecomment-1131849637
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I don't think so. That staging kf5 bump may gonna take weeks to arrive to master, and since this is just a patch bump, and it includes the fix for calligra on poppler 22.04, which is currently broken on master, I'd think this is better in master before the staging rebuild.
