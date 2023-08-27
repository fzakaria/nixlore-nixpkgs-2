From: "rastersoft" <rastersoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-data
Date: Sun, 27 Aug 2023 20:44:52 +0000
Message-ID: <251437.c1694758244@nixpkgs.nixlore.dev>
In-Reply-To: <251437@nixpkgs.nixlore.dev>
References: <251437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251437#issuecomment-1694758244
X-GitHub-Login: rastersoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link the gschema.xml file at /usr/share/glib-2.0/schemas folder, run there "sudo glib-compile-schemas", and try again. If it works, great. If not, just remove the link and run again "sudo glib-compile-schemas" to undo the changes.
