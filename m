From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt5: 5.15.0 -> 5.15.2
Date: Thu, 10 Dec 2020 19:40:22 +0000
Message-ID: <106118.c742750507@nixpkgs.nixlore.dev>
In-Reply-To: <106118@nixpkgs.nixlore.dev>
References: <106118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106118#issuecomment-742750507
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have re-built `qt515` and the only failure was `qtwebkit`, which was failing before. At this point, I think any other failures can be fixed in the staging stabilization period. Unless there is any objection from @NixOS/qt-kde, I will rebase this onto staging and merge. (I will wait at least 24 hours for objections, but I feel like the risk is low because it has to go into staging.)
