From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.4.4 -> 2.0.0
Date: Sat, 09 Sep 2023 10:12:59 +0000
Message-ID: <253687.c1712476006@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687#issuecomment-1712476006
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade to 2.0.0 is broken, as the javascript files for the tracker (at least) are not built. See https://github.com/plausible/analytics/blob/master/Dockerfile#L33-L49 for how plausible builds those files for production
