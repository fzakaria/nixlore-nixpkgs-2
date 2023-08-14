From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix UB in diff gutter
Date: Mon, 14 Aug 2023 17:59:02 +0000
Message-ID: <249163.c1677820826@nixpkgs.nixlore.dev>
In-Reply-To: <249163@nixpkgs.nixlore.dev>
References: <249163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249163#issuecomment-1677820826
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I was hoping there would be a new helix release sooner, but as I'm not sure how long it will take until then (https://github.com/helix-editor/helix/issues/7896#issuecomment-1677393131 says it could be sometime this or next month), I thought It'd be best to temporarily patch it here ourselves.

It's not just that there's UB, the bug actively prevents me from using helix on any committed files in a git repo which is kinda annoying.
