From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua updater: support in-repo rockspecs
Date: Tue, 17 Aug 2021 14:03:54 +0000
Message-ID: <134336.rc690403986@nixpkgs.nixlore.dev>
In-Reply-To: <134336.patch.6312bac40846@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev> <134336.patch.6312bac40846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336#discussion_r690403986
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -1,89 +1,89 @@
> -name,server,version,luaversion,maintainers

Would you consider switching to `json` format or something similar ? This file is edited by humans, some other format may be easier to edit and add additional fields when necessary.
