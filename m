From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Thu, 11 Nov 2021 13:03:02 +0000
Message-ID: <145458.c966284871@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-966284871
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option would be to change the documentation for the `zfsUnstable` derivation and NixOS option and simply track the `master` branch at all times with no restrictions on kernel compatibility. Truly unstable, so to speak.

I only remember in the past this used to be not enough because sometimes PRs where needed to fix kernel compatibility. But it could be that things changed.
