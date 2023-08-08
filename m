From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openttd: add some missing dependencies
Date: Tue, 08 Aug 2023 02:34:51 +0000
Message-ID: <247671.c1668820336@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671#issuecomment-1668820336
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion I've rebase your PR and force-pushed since there was an openttd update on master since. Furthermore, there seems more dependencies have been missing according to the cmake configure phase. I've added those. Please review my changes.

`harfbuzz` doesn't seem to be used - at lease the configure phase doesn't complain about it. Do you have more information about that?
