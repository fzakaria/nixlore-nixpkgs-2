From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bug: fix cni plugin version setting
Date: Tue, 11 Aug 2020 21:35:06 +0000
Message-ID: <95174.c672291396@nixpkgs.nixlore.dev>
In-Reply-To: <95174@nixpkgs.nixlore.dev>
References: <95174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95174#issuecomment-672291396
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks like it could be a bug in the way the `buildFlagsArray` attribute of `buildGoModule` is working as well.

No, `buildFlagsArray` seems to be working correctly. The plugins themselves are reporting their version correctly (0.8.6).
