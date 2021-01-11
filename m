From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Mon, 11 Jan 2021 19:17:01 +0000
Message-ID: <108154.c758165317@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-758165317
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I updated the gist, used a new git revision too. There's now a patch that removes that section from the manifest.json for chromium embedded into the nix file, because I don't want the hassle of updating two gists. As a result there is now $out/share/tabfs/extension-firefox and $out/share/tabfs/extension-chromium. The latter is the patched variant.
