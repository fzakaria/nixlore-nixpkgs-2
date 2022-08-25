From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removeReferencesTo: kill lone hashes
Date: Thu, 25 Aug 2022 21:57:57 +0000
Message-ID: <188299.r1086156980@nixpkgs.nixlore.dev>
In-Reply-To: <188299@nixpkgs.nixlore.dev>
References: <188299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188299#pullrequestreview-1086156980
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reference scanner does check for the store prefix, and the hash, but doesn't actually check for the `/` in between and everything after the hash, but I'm unsure.

@adisbladis, any thoughts?
