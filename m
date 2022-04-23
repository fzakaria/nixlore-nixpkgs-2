From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: fix rpath for executable chrome_crashpad_handler
Date: Sat, 23 Apr 2022 08:49:11 +0000
Message-ID: <169854.c1107435837@nixpkgs.nixlore.dev>
In-Reply-To: <169854@nixpkgs.nixlore.dev>
References: <169854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169854#issuecomment-1107435837
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chrome_crashpad_handler` exists only since Electron 15.x 

Can you please update your commit to handle this correctly? For example via `optionalString (! versionOlder version "15.0.0") ...`
