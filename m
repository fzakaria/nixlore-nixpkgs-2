From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: don't add superfluous inputs
Date: Mon, 17 Jul 2023 23:40:23 +0000
Message-ID: <227825.c1639040486@nixpkgs.nixlore.dev>
In-Reply-To: <227825@nixpkgs.nixlore.dev>
References: <227825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227825#issuecomment-1639040486
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any way i can help this effort? if we renamed `wrapGAppsHook` -> `wrapGAppsHook3` and introduced a flavorless `wrapGAppsHook`, the work to move `wrapGAppsHook{3,4}` users to the flavorless version could be more distributed. i'd happily port all the packages i deploy to my own machines.

or maybe i should just whittle down Jan's list [above](https://github.com/NixOS/nixpkgs/pull/227825#discussion_r1174619250) by adding gtk3/gtk4 as appropriate?
