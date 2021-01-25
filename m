From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Mon, 25 Jan 2021 13:55:19 +0000
Message-ID: <110687.c766832612@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766832612
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like a simple enough change; I wonder if we could use hnix to do a full “unused variable” pass in the future.
