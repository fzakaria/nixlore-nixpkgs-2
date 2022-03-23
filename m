From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Wed, 23 Mar 2022 08:18:15 +0000
Message-ID: <152113.c1076068433@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1076068433
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem of `$HOME` is that it forbids multi-users installation I guess no? Also, if davinci is enabling the key while installing the software, `$HOME` won't be defined I guess as this is in a sandbox (if the activation is done when starting the software it should not be a problem). By the way, is it fine to link arbitrary folders in the nix store (when packaging proprietary softwares without using BuildFhs for instance), like `/var/log/myprogram` for databases or log files?
