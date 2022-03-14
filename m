From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: enable RLBox sandboxing
Date: Mon, 14 Mar 2022 13:06:32 +0000
Message-ID: <163484.c1066762032@nixpkgs.nixlore.dev>
In-Reply-To: <163484@nixpkgs.nixlore.dev>
References: <163484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163484#issuecomment-1066762032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm not sure why you weren't requested for review, but I touched your wasilibc package in this change and upgraded the llvm version used for wasm32. Hope you're fine with the changes.

That being said, what do you think about backporting these changes to release-21.11?
