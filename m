From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Wed, 11 Nov 2020 06:44:25 +0000
Message-ID: <103102.c725235756@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-725235756
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If mingw is disabled by default, perhaps it could be added as a new attribute so that it's cached? 

Considering it's enabled by default in (at least) Arch and official wine repos, some users may expect it to be enabled by default in NixOS too. Having to override wine for e.g. lutris and also build wine (which takes a pretty long time) is a lot of friction for an unexperienced NixOS user (or someone with not so powerful hardware).
