From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: refactor update script
Date: Sat, 09 Apr 2022 22:46:11 +0000
Message-ID: <167768.c1094136581@nixpkgs.nixlore.dev>
In-Reply-To: <167768@nixpkgs.nixlore.dev>
References: <167768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167768#issuecomment-1094136581
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed a lot of duplicate versions printed while I was updating that extensions.json locally, because it didn't contain any extensions for gnome-shell 42, and since each download took about a second for me it was a bit infuriating, so I changed it.

I didn't have any numbers to answer your question @piegamesde , so I wrote this handy script which uses the extensions.json as input and counts duplicates in shell_version_map by the version field:

https://gist.github.com/tu-maurice/3d84f3f64981f4a2ce8f2007873710ea

It shows this for my updated local version of the extensions.json

`1833 downloads of which 899 were unwarrented.`

So my answer is: about half.
(Tbh I expected about 20-30%)
