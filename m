From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 03 Mar 2022 14:52:01 +0000
Message-ID: <147077.c1058120152@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1058120152
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see updateManyAttrPaths can apply arbitrary update functions, while mergePatch only overrides/removes attrs, so it’s slightly more powerful.

In less serious terms, I had started to implement lenses in nix, which are a full superset of this :)
https://code.tvl.fyi/tree/users/Profpatsch/lens.nix?id=4b5271e69851dcbf42794c3a1056a57b80a89041#n106

But I’m not opposed to merging.
