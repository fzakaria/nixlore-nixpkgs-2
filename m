From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Tue, 12 Jul 2022 20:18:52 +0000
Message-ID: <177579.c1182463045@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#issuecomment-1182463045
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mindavi This does not build with gnat6 or 9. Gnat 6 and 9 are still broken; only gnat 10/11/12 are supported (though gnat10 may not build either). This is not surprising -- its unlikely that you could build, say, GCC 3.x with GCC 12.x.

Sure, but 11 and 12 were also failing to build (I edited those in after re-reading the initial PR message, since I just picked the first few fails before).
