From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-replay-source: init at 1.6.12
Date: Wed, 08 Nov 2023 09:16:04 +0000
Message-ID: <252191.c1801385157@nixpkgs.nixlore.dev>
In-Reply-To: <252191@nixpkgs.nixlore.dev>
References: <252191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252191#issuecomment-1801385157
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I believe it's an obs nix package bug that you're surfacing for the first time from a plugin. Looks like upstream is [vendoring it](https://github.com/obsproject/obs-studio/tree/master/deps/uthash) and their wrapper include file may fail to reference the right .h without some cajoling.
