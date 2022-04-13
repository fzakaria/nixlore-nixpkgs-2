From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 14:23:56 +0000
Message-ID: <168423.c1098115066@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#issuecomment-1098115066
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures under 310 seem to be the use of `collections.Mapping`, which is now `collections.abc.Mapping`

This has been fixed in the github version but hasn't made it to pypi yet (currently release was 0.5.2 from 2019, github is tagged at 0.6.0-alpha10), happy to migrate to the github version if this is a blocker.
