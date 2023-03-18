From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Qtile
Date: Sat, 18 Mar 2023 10:41:49 +0000
Message-ID: <221761.c1474808969@nixpkgs.nixlore.dev>
In-Reply-To: <221761@nixpkgs.nixlore.dev>
References: <221761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221761#issuecomment-1474808969
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So pywlroots is behind on wlroots support and qtile is behind on pywlroots support. Name a better trio, I'll wait. :clap: 

On a more serious note: Feel free to do the revert, I have no strong opinion on the matter. If this becomes a regular fallout `passthru.skipBulkUpdate` on `pywlroots` may become an option.
