From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Mon, 07 Jun 2021 15:08:38 +0000
Message-ID: <125113.c856017560@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-856017560
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach I have some few additional fixes, so I created a new PR in #126082. The problem with ignored keypresses still remains, but it turned out to be a problem with the WebKitGTK package, so it deserves a separate issue. Since critical issues in the Nyxt package has now been addressed, I believe this is now ready for review. Could you please take look?
