From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: runtime crash on aarch64-darwin
Date: Thu, 04 Apr 2024 20:17:16 +0000
Message-ID: <247162.c2038132404@nixpkgs.nixlore.dev>
In-Reply-To: <247162@nixpkgs.nixlore.dev>
References: <247162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247162#issuecomment-2038132404
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more closely at the crash logs in Console.app and adding a lot of debug print statements, it seems to be crashing at this line of `unsafe` code: https://github.com/espanso/espanso/blob/db97658d1d80697a635b57801696c594eacf057b/espanso-detect/src/mac/mod.rs#L253
