From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Mon, 20 Sep 2021 13:10:11 +0000
Message-ID: <138641.c922913114@nixpkgs.nixlore.dev>
In-Reply-To: <138641@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#issuecomment-922913114
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just enable some of them without introducing an option?  Example candidate: TFO.  EDIT: dnstap as well, probably.

_Though I personally don't have much experience with TFO in DNS.  It seems not common in practice, with either client or server not having it turned on.  Some kernel setting is also needed IIRC._
