From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Mon, 18 Jan 2021 15:52:08 +0000
Message-ID: <109647.r570607098@nixpkgs.nixlore.dev>
In-Reply-To: <109647@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#pullrequestreview-570607098
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I don't see any real reason not to merge this. This is a breaking change but I assume that calling `swaybg` directly is very uncommon and resulting errors should be both easy to notice and resolve. Not sure why we didn't discuss patching Sway in #60434 though.

Reviewed-by: primeos <primeos@users.noreply.github.com>
