From: "rastersoft" <rastersoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-data
Date: Sun, 27 Aug 2023 19:54:07 +0000
Message-ID: <251437.c1694747552@nixpkgs.nixlore.dev>
In-Reply-To: <251437@nixpkgs.nixlore.dev>
References: <251437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251437#issuecomment-1694747552
X-GitHub-Login: rastersoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not enough because that's the "source" file; all the schemas are compiled into a "gschemas.compiled" file. You have to run

    sudo glib-compile-schemas

inside that folder
