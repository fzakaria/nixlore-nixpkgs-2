From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Mon, 28 Feb 2022 21:51:52 +0000
Message-ID: <161003.c1054699433@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1054699433
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I misunderstanding something?

Could be me. I’m assuming the file extension and other information will need to come from somewhere. That can’t be the build system because the app might not be installed yet. For the actual identifier itself, is there a reason not to make something up?

I should also note that my mention of rewriting the logic was concerned more with the complexity of keeping the data manipulation maintainable if/when it gets to be too much to do in Bash than it was with how the UTI information would be sourced.
