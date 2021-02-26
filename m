From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Fri, 26 Feb 2021 19:06:38 +0000
Message-ID: <103135.c786837888@nixpkgs.nixlore.dev>
In-Reply-To: <103135@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#issuecomment-786837888
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to upstream the patch to evolution, and upstream came up with a better solution. A simple wrapper with an environment variable without symlinkjoin will be available starting next release: https://gitlab.gnome.org/GNOME/evolution/-/merge_requests/77#note_1044591
