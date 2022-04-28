From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 16:48:04 +0000
Message-ID: <170346.c1112434871@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1112434871
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a random Python package from the web. Seems that I can unpack it using `wheel unpack package.whl`, and I can repack it with `wheel pack package-dir/`. There is a `METADATA` file there, in a easy enough format that it should be possible to patch using regex.

Looks easy enough. Do we always generate a `wheel` before installing?
