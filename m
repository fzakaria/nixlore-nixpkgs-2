From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lighttpd is missing the directory listing mod
Date: Sun, 24 Jul 2022 13:59:11 +0000
Message-ID: <182663.c1193323985@nixpkgs.nixlore.dev>
In-Reply-To: <182663@nixpkgs.nixlore.dev>
References: <182663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182663#issuecomment-1193323985
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're thinking of the `mod_dirlisting` (note the `ing` suffix) it is (supposed) to be enabled by default: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/lighttpd/default.nix#L15-L16.

However, I wonder if the eval time asserting of known modules is worth it. Should we just drop it? What kind of error does lighttpd produce if we try to load a missing module?
