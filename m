From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Mon, 03 May 2021 05:45:12 +0000
Message-ID: <121532.c831034086@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-831034086
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of what I had in mind, before the idea of a CFP, was to keep the existing interfaces working at least for a while with warnings. And for the CFP, that would be a requirement: implementing the existing interface for backwards compatibility. This requirement should help ensure the "one true" implementation is flexible enough for at least all of Nixpkgs' needs.
