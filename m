From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Wed, 26 Apr 2023 20:02:06 +0000
Message-ID: <228374.r1402722701@nixpkgs.nixlore.dev>
In-Reply-To: <228374@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#pullrequestreview-1402722701
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for taking this on; this looks much better than our hacks in #226145! :slightly_smiling_face: 

---

> The next part will be configuring Rust in Nixpkgs to build UEFI applications in a way that's compatible with our compiler wrappers. That work is well under way, but it requires discussing some patches with Rust upstream before it makes sense to integrate it into Nixpkgs.

Is the plan to get `rustc` to (when using `lld-link`) emit UNIX style command line args for Windows targets so we don't have to rework `cc-wrapper`/`ld-wrapper`?

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
