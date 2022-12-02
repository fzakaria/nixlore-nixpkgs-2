From: "Kirens" <Kirens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: change phase of luarocks-move-data hook
Date: Fri, 02 Dec 2022 02:01:15 +0000
Message-ID: <203666.c1334668381@nixpkgs.nixlore.dev>
In-Reply-To: <203666@nixpkgs.nixlore.dev>
References: <203666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203666#issuecomment-1334668381
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a test using a dummy package. Could have used gitsigns-nvim instead, but didn't think of that, don't know if that matters much. I'm happy to get feedback if there is anything.

`tests.run_nvim_with_ftplugin` isn't terminating for me, but that should be unrelated and seems due to a change in ftdetection between 0.7 and 0.8, and hopefully fixed in 0.9 now that the lua migration of that part is complete.
