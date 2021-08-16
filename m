From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Mon, 16 Aug 2021 13:48:36 +0000
Message-ID: <130857.c899526032@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#issuecomment-899526032
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy for both.
Let me know whatever works best for you.

yeah testing a module you basically have to switch the nixpkgs running on your system to the one in the PR.
Otherwise run with the normal nixpkgs and make some overrides to coincide with the PR.

Since services are just system services, you can start and stop them at will. (I'm mentioning that in case you need to run on local and don't want to have it running all the time). You can also make some overrides to the module to not have your service start on boot. Manipulating nixosModules takes a bit of practice, but It worth it I think. Feel free to ask if anything doesn't make sense.
