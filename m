From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix build on x86_64-darwin
Date: Sun, 13 Nov 2022 12:48:19 +0000
Message-ID: <199940.c1312723127@nixpkgs.nixlore.dev>
In-Reply-To: <199940@nixpkgs.nixlore.dev>
References: <199940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199940#issuecomment-1312723127
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I’ll take a look at it. The other edk2 packages don’t support aarch64-darwin, so the fix may be to limit edk2-uefi-shell similarly.
