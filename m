From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lighttpd is missing the directory listing mod
Date: Sun, 24 Jul 2022 14:01:26 +0000
Message-ID: <182663.c1193324540@nixpkgs.nixlore.dev>
In-Reply-To: <182663@nixpkgs.nixlore.dev>
References: <182663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182663#issuecomment-1193324540
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://redmine.lighttpd.net/projects/1/wiki/Server_modulesDetails again, I guess we can/should add those three modules (`mod_indexfile`, `mod_dirlisting`, `mod_staticfile`) to the `knownModules` list, since that'd be less confusing for users.
