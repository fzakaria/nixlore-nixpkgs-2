From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-open-any-terminal appears not to create relevant schemas
Date: Sun, 08 Oct 2023 11:06:05 +0000
Message-ID: <259586.c1751999254@nixpkgs.nixlore.dev>
In-Reply-To: <259586@nixpkgs.nixlore.dev>
References: <259586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259586#issuecomment-1751999254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected, see https://github.com/NixOS/nixpkgs/issues/33277. We do not expose schemas globally to avoid conflicts.
