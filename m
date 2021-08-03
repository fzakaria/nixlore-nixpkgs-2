From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 03 Aug 2021 14:15:42 +0000
Message-ID: <96910.c891884106@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-891884106
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased and dropped some commits that are not necessary in my opinion. I haven't tested again though yet.

The thing that really is necessary is https://github.com/NixOS/nixpkgs/pull/96910/commits/319e9b2e74fef8a7c22a5fb595ea331168d965ad. But the current migration is not a good way to manage this as this could prevent people from upgrading if they don't want to make these changes. I would propose adding some option like `services.wordpress.usePluginAndThemeDirectoriesWithoutVersion = true;` or so and documenting migration instructions there. Then maybe also adding a note to the release notes that this is recommended. What do you think?
