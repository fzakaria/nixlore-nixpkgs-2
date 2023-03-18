From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Qtile
Date: Sat, 18 Mar 2023 10:36:39 +0000
Message-ID: <221761.c1474808093@nixpkgs.nixlore.dev>
In-Reply-To: <221761@nixpkgs.nixlore.dev>
References: <221761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221761#issuecomment-1474808093
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mweinelt (since you did the pywlroots bump)

The pywlroots bump from #218614 and the last staging-next broke qtile (the only reverse dep of pywlroots) since qtile currently requires pywlroots 0.15 until a new release supports 0.16
