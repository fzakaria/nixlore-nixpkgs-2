From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: support user provided RIME data packages
Date: Fri, 03 Mar 2023 14:18:32 +0000
Message-ID: <219315.c1453600182@nixpkgs.nixlore.dev>
In-Reply-To: <219315@nixpkgs.nixlore.dev>
References: <219315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315#issuecomment-1453600182
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with ibus on GNOME and fcitx5 on KDE using this flake.
<https://gist.github.com/linyinfeng/fad9e88e02c36197ba82a373758ff258>

Currently, `rime-ice` and `rime-data` have overlap files and cannot be used together, so I tried to package some fine-grained RIME packages in [my nur-packages repository](https://github.com/linyinfeng/nur-packages) for testing.
