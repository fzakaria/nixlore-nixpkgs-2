From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: switch back to normal webkitgtk
Date: Mon, 20 Dec 2021 01:01:36 +0000
Message-ID: <151354.r835929020@nixpkgs.nixlore.dev>
In-Reply-To: <151354@nixpkgs.nixlore.dev>
References: <151354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151354#pullrequestreview-835929020
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Considering the relevant issue has been marked as fixed, this is probably fine, but even if it weren't, I think using a special version of webkitgtk is bad practice. If the problem reappears we should just wrap the executable to set the variable.

Personally it also works for me, aarch64-linux and Wayland.

Reviewed-by: L-as <L-as@users.noreply.github.com>
