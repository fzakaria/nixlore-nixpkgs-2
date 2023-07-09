From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Sun, 09 Jul 2023 09:41:28 +0000
Message-ID: <224822.c1627662026@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1627662026
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, rephrase: maybe we can handle the cases where `_FORTIFY_SOURCE` is being redefined by figuring out some way to automatically override it with level 3, and then the only packages that would need modification/opting out would be ones where `fortify3` actually breaks things regardless?
