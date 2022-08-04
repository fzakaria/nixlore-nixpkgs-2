From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd warns about `unmerged-usr` on NixOS
Date: Thu, 04 Aug 2022 01:47:45 +0000
Message-ID: <184826.c1204665043@nixpkgs.nixlore.dev>
In-Reply-To: <184826@nixpkgs.nixlore.dev>
References: <184826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184826#issuecomment-1204665043
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we _actually_ care, the taint flag has been there for a while, they're just making it louder.

@K900 How are they making it louder other than the initial addition of the flag?

> I didn't check it but I would assume that nothing for us changes.

@SuperSandro2000 The thing is, I can't find anything on the systemd side as to what exactly "dropping support" for this in systemd will mean. Like, will systemd things start breaking? Or will the maintainers just stop officially supporting our setup? (I've asked this question in the systemd issue.)
