From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.34 -> 0.3.35
Date: Sun, 12 Sep 2021 14:38:56 +0000
Message-ID: <137533.c917649094@nixpkgs.nixlore.dev>
In-Reply-To: <137533@nixpkgs.nixlore.dev>
References: <137533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137533#issuecomment-917649094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bluetooth codecs are now compiled into sperate plugins which are dynamically loaded. This makes it possible to change the plugin implementation or ship plugins separately without having to recompile the bluetooth module.

Can someone verify that it uses a correct directory (since the package has multiple outputs).
