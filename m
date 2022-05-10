From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 10 May 2022 09:10:04 +0000
Message-ID: <164163.c1122131670@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1122131670
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the right solution for `signal-desktop` would be to double wrap it with a non-binary wrapper, that sets the appropriate flag?
