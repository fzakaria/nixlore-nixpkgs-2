From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging cisco packet-tracer computer networking tool:
Date: Wed, 31 Mar 2021 05:19:09 +0000
Message-ID: <97635.c810769881@nixpkgs.nixlore.dev>
In-Reply-To: <97635@nixpkgs.nixlore.dev>
References: <97635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97635#issuecomment-810769881
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated my gist to 8.0. Needed to add a couple things to get it working. Might be able to be cleaned up a bit, but it works.

chmod 755 "$out"

Oh, so you add chmod 755 to the output, that's how to fix the suspicious ownership or permission?
