From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 04 Apr 2023 17:58:12 +0000
Message-ID: <221861.r1371506679@nixpkgs.nixlore.dev>
In-Reply-To: <221861@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#pullrequestreview-1371506679
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, with the difference that `enableBloat` should just default to `true` (and perhaps explicitly mark the bloat+darwin combination as broken/unsupported, assuming that's still the case)
