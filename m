From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:29:38 +0000
Message-ID: <90019.c641790683@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641790683
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I see it correctly we can build the key with this command (from the download root):
~~~
( cd source/d0_blind_id && ./configure --enable-static --disable-shared $(RIJNDAELDETECT_CONFIGURE) )
make -C source/d0_blind_id
~~~

This could help as to still have the three different xonotic versions. Also for download time I would prefer to stick to the source zip, as it's much smaller.
