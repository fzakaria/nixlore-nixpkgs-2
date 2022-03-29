From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Tue, 29 Mar 2022 05:01:29 +0000
Message-ID: <164132.c1081405199@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#issuecomment-1081405199
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line should be patched to refer to the installed files: https://github.com/trakBan/ipfetch/blob/fc295bfda4f9fea6eee9f6f3f2dabc26b6f25be4/ipfetch#L66 (e.g. with sed or substituteInPlace). Maybe you installed using the setup.sh script earlier? Then the files would be in the /usr/share/ipfetch path for you.
