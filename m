From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Mon, 29 Aug 2022 07:12:26 +0000
Message-ID: <188774.c1229871471@nixpkgs.nixlore.dev>
In-Reply-To: <188774@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#issuecomment-1229871471
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>BTW are you aware you can use the passthru.updateScript with:

Unfortunately the update script doesn't work because Zoom has changed their page layout; for the Linux download page, the version number is not printed onto the screen until you click the dropdown menu and select "Other Linux". I figured I'd at least update the versions in a quick PR and fix the update script later.

Also the update script seems to only update the version for my own platform (Linux) and not for other platforms. I figured Mac users would like an update too :)
