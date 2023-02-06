From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvisual: pull upstream fix for pkg-config SDL1 discovery
Date: Mon, 06 Feb 2023 20:15:53 +0000
Message-ID: <214991.r1285944099@nixpkgs.nixlore.dev>
In-Reply-To: <214991@nixpkgs.nixlore.dev>
References: <214991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214991#pullrequestreview-1285944099
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, also built ok for both x86_64-linux and cross-compiling to aarch64-multiplatform.

Also built `gst_all_1.gst-plugins-base` which is the sole reverse dependency of libvisual for both cross and non-cross.

`strictDeps` would be nice as well because this goes to staging anyway, I guess. Let me try building it with that too (should work since cross always enables that). --> no problems there.

Thanks for picking this up quickly :sparkles:

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
