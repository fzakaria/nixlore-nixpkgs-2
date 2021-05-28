From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemsettings5 crash on launch on release-21.05
Date: Fri, 28 May 2021 12:53:29 +0000
Message-ID: <124365.c850397931@nixpkgs.nixlore.dev>
In-Reply-To: <124365@nixpkgs.nixlore.dev>
References: <124365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124365#issuecomment-850397931
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to change anything unfortunately. I'm bisecting to try to find which commit introduced the bug (I'm hitting quite a lot of derivations not cached, it's taking a while ^^').
