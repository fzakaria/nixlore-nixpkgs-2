From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updateAutotoolsGnuConfigScriptsHook: preserve original timestamps
Date: Fri, 02 Jun 2023 15:30:23 +0000
Message-ID: <235146.c1573930939@nixpkgs.nixlore.dev>
In-Reply-To: <235146@nixpkgs.nixlore.dev>
References: <235146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235146#issuecomment-1573930939
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up being a red herring. Timestamps of copied files are from 1970. They are always older than unpacked tarball. Initial problem was build environment impurity. Let's close it.
