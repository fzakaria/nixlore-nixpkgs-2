From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Mon, 31 Jul 2023 02:12:32 +0000
Message-ID: <246244.c1657393415@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1657393415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we go down this route, would it make sense to move more (or even all) of these to the end, so that the UI is a consistent "hardening flags are forced and must be overridden out-of-band"?
