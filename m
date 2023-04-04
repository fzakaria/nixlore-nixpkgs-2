From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Oni2: Update Python and Update License
Date: Tue, 04 Apr 2023 09:34:41 +0000
Message-ID: <223107.c1495652708@nixpkgs.nixlore.dev>
In-Reply-To: <223107@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107#issuecomment-1495652708
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to write here.

So, after some digging, it becomes evident that the project is really outdated. One of the dependencies of Oni2, skia, depended on Python 2 in the past. This dependency was removed over 3 years ago, making esy work with both Python 2 and Python 3, but Oni2 didn't update skia, so now it's just broken.

This is fixable, but even then there were some updates to the building system in Nixpkgs which are incompatible with skia because how old it is. Maybe I have mistaken, but that's just the impression I got.

Build failures are fixable (I hope), but I don't have a feeling this is worth fixing and worth being merged into Nixpkgs.
