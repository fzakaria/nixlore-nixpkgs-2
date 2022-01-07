From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 14:22:12 +0000
Message-ID: <153497.r846653349@nixpkgs.nixlore.dev>
In-Reply-To: <153497@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#pullrequestreview-846653349
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Working perfectly

Testing instructions
```sh
# on the nixpkgs folder
git fetch https://github.com/romildo/nixpkgs upd.graphite-gtk-theme:romildo/package/gtk-graphite
git checkout romildo/package/gtk-graphite 
nix-env -f default.nix -iA graphite-gtk-theme
# then change the theme using your DE, for example Appearance on XFCE
```

Reviewed-by: lucasew <lucasew@users.noreply.github.com>
