From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Mon, 05 Jul 2021 16:22:27 +0000
Message-ID: <129285.c874223672@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-874223672
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to apply the same plugins? For example one plugin might no longer be supported, so it's breaking when we do try to apply it.

Do plugins have custom update routines? If it doesn't make a difference it it's loaded or not during upgrade then this shouldn't be a problem
