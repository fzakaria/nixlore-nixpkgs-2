From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ammonite, avfs, httrack, nikto, xbase: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:51:18 +0000
Message-ID: <601270.r6315355871@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270#pullrequestreview-6315355871
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the quick follow-up! I rebuilt `avfs`, `nikto` and `xbase` on x86_64-linux at the new head:

- `avfs` and `nikto` produce the same store paths as before
- `xbase` gets a new path from the `postFixup` -> `postInstall` move, as expected; `xbase64-config` has the same shebang and `--libs` still works

One tiny thing in the new description, entirely optional: it mentions moving build tools to `nativeBuildInputs`, but as far as I can see none of the commits here touch `nativeBuildInputs`. Might be worth dropping that part so it matches the diff.

Assisted-by: Claude Code (Claude Fable 5.2), reviewed and verified by me.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
