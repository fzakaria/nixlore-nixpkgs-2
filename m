From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: GStreamer fails under Heroic with Wine-GE
Date: Mon, 03 Jul 2023 19:46:29 +0000
Message-ID: <215213.c1619061984@nixpkgs.nixlore.dev>
In-Reply-To: <215213@nixpkgs.nixlore.dev>
References: <215213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215213#issuecomment-1619061984
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, GStreamer still doesn't work in Heroic if you set the option "Prefer system libraries". Both on 32 bit and 64 bit games.
Setting `GST_PLUGIN_PATH` or similar doesn't fix the problem.
