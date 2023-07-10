From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 10 Jul 2023 00:44:02 +0000
Message-ID: <225513.c1627887772@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1627887772
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, crashing in the absence of fonts strikes me as a problem that should be solved upstream, but the closure of `fontconfig.out` is only ~2MB so I guess we can set `FONTCONFIG_FILE` to that in all wrapped Julias.

I just pushed a commit that does this, could you perhaps verify the fix works @fedeinthemix ?
