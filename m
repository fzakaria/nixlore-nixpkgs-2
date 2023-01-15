From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: inupt-method not work
Date: Sun, 15 Jan 2023 09:45:27 +0000
Message-ID: <210865.c1383104716@nixpkgs.nixlore.dev>
In-Reply-To: <210865@nixpkgs.nixlore.dev>
References: <210865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210865#issuecomment-1383104716
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK allows us to use the GTK_IM_MODULE_FILE environment variable to force immodules.cache to be specified, so I try to temporarily solve this problem.
https://github.com/NixOS/nixpkgs/pull/210732
