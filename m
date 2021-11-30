From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Tue, 30 Nov 2021 14:11:29 +0000
Message-ID: <140168.c982672723@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-982672723
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry (and others): Generally everything that is not a breaking change can simply be backported. If it is a breaking change it can be introduced in a non-breaking manner (for example a breaking package updated could be introduced with a different name, as has been done with yggdrasil 4 in 21.05) without affecting the defaults.

For maintainers: just add the backport release-21.11 tag before merge and merge the PR the bot generates

Edit: In case it wasn't clear the release is cut, so everything that comes after the cut is a backport.
