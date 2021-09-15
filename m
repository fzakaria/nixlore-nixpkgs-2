From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Wed, 15 Sep 2021 11:05:35 +0000
Message-ID: <137649.c919921246@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-919921246
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems the fix has not worked for me. It _may_ be due to using the home-manager module; however, I have overriden its `firefox.package` to use the patched version and the only noticeable difference is that now a tiny vertical line appears where the context menus should be. The freezing caused by it and the fact that the menu itself is still unusable are still present, though.
