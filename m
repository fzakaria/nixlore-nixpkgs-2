From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Mon, 29 Aug 2022 18:45:43 +0000
Message-ID: <188630.c1230715547@nixpkgs.nixlore.dev>
In-Reply-To: <188630@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#issuecomment-1230715547
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If something we should mark it as broken on darwin due to the build failure there:
```
checking whether to enable inotify support... yes, shared
configure: error: Your system does not support inotify
builder for '/nix/store/20hjnm3ajb6svaq09dmh4a96ln8x7kml-php-inotify-3.0.0.drv' failed with exit code 1
```
