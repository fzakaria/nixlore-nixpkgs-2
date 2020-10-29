From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix building on darwin
Date: Thu, 29 Oct 2020 18:12:19 +0000
Message-ID: <102059.c718931265@nixpkgs.nixlore.dev>
In-Reply-To: <102059@nixpkgs.nixlore.dev>
References: <102059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102059#issuecomment-718931265
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be disabled on auto (the default value) but that somehow broke on the last update I think.

IMO that would be strange, it should be enabled by default. At least on Linux we use `-Dauto_features=enabled` for quite some time now (enables all features, previously we disabled them by default). But I'm not sure if we have any Darwin hacks for this.
