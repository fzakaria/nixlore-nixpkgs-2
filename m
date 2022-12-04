From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 13:41:45 +0000
Message-ID: <197222.c1336414843@nixpkgs.nixlore.dev>
In-Reply-To: <197222@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#issuecomment-1336414843
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius as a final adjustment, do you think it would be better to delete the precompiled shared libraries that come with the source distribution, as to decrease the output size?

If those are completely useless for NixOS because they are not patched or whatever, yes.
But it may make it harder to maintain the package if they change this kind of stuff.
