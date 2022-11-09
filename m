From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: export unwrapped
Date: Wed, 09 Nov 2022 11:15:13 +0000
Message-ID: <200336.c1308596088@nixpkgs.nixlore.dev>
In-Reply-To: <200336@nixpkgs.nixlore.dev>
References: <200336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200336#issuecomment-1308596088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we would need to rebuild the package everytime we change that which the wrapper tried to avoid. How about doing something similar to https://github.com/SuperSandro2000/nixpkgs/commit/98d675dbaa94d5de586a8e3da01fa29a6b839069 even if it wastes disk space?
