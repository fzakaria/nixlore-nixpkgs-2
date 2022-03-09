From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Wed, 09 Mar 2022 16:04:26 +0000
Message-ID: <153091.c1063087202@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1063087202
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My AMD+NVIDIA laptop died so I was unable to continue working until it was fixed.

Although, It looks like this is ready to be merged.

Removing the (probably) inert `Option "AccelMethod" "none"` parameter I think should be handled in a follow up PR to make sure it doesn't adversely affect Intel machines.

/marvin opt-in
/status needs_reviewer
