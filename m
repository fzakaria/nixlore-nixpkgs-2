From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add benchmark support in shellFor
Date: Tue, 03 Nov 2020 08:23:21 +0000
Message-ID: <102323.c720971961@nixpkgs.nixlore.dev>
In-Reply-To: <102323@nixpkgs.nixlore.dev>
References: <102323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102323#issuecomment-720971961
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me quite a few hours, but I finally picked apart `shellFor` and figured out what was going on here.

@harendra-kumar It turns out you were right.  I commented about fixing this in https://github.com/NixOS/nixpkgs/pull/102598#issuecomment-720963892.
