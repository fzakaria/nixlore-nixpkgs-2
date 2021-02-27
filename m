From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Spotifyd rust packages
Date: Sat, 27 Feb 2021 10:53:34 +0000
Message-ID: <114309.c787053888@nixpkgs.nixlore.dev>
In-Reply-To: <114309@nixpkgs.nixlore.dev>
References: <114309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114309#issuecomment-787053888
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add some historical context here (who knows how long this will continue to happen):
I first applied the fix that was applied here (again) in https://github.com/NixOS/nixpkgs/pull/106050 which got removed in #109681 for no reason that I can see. We now also lack any kind of documentation in the source code why that older rustc is desired. History tells me someone will try to compile with the latest and greatest, sees no compiler errors and will open a PR that will bump the version again.
