From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Wed, 16 Dec 2020 11:10:13 +0000
Message-ID: <107017.c746119491@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-746119491
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, you're right, if I build from a nixpkgs clone at that commit I do get the same hash as you pasted above. Rebuilding my system with some overlays disabled at the moment (not overlaying anything so low-level that I'd expect it to affect this, but apparently it does). I'll keep this issue open while I investigate, maybe it will turn up something useful for future visitors.
