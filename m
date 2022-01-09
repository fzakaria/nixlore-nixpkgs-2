From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 08:48:29 +0000
Message-ID: <154051.c1008255550@nixpkgs.nixlore.dev>
In-Reply-To: <154051@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#issuecomment-1008255550
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we insert the msa client-id in the buildprocess without referencing to the upstream client-id? Maybe with some kind of regex replacement actually referencing the field name and not its upstream value?

From what I understand, `Launcher_MSA_CLIENT_ID` can be passed as a CMake option directory because https://github.com/PolyMC/PolyMC/blob/develop/CMakeLists.txt#L78 does not change the value if it's already in the cache.
