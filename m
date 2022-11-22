From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 1.0.0 -> 1.1.0
Date: Tue, 22 Nov 2022 22:49:08 +0000
Message-ID: <191550.c1324337313@nixpkgs.nixlore.dev>
In-Reply-To: <191550@nixpkgs.nixlore.dev>
References: <191550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191550#issuecomment-1324337313
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gotten it to work. The problem was, that I have removed the surrounding `toPythonModule` because it did not change the derivation when I removed it and I thought that `buildPythonApplication` already does that. Apparently it messed with uwsgi somehow.

This is now ready for review again.
