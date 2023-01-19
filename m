From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse.plugins.discourse-reactions: Init
Date: Thu, 19 Jan 2023 12:16:59 +0000
Message-ID: <210837.c1396889152@nixpkgs.nixlore.dev>
In-Reply-To: <210837@nixpkgs.nixlore.dev>
References: <210837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210837#issuecomment-1396889152
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `update.py` script should be able to handle this plugin. Can you try adding it to the [list of plugins](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/web-apps/discourse/update.py#L284-L304)?
