From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ardour_5 fails to build: error: invalid conversion from 'volatile void*' to 'void*'
Date: Mon, 27 Sep 2021 12:08:54 +0000
Message-ID: <139549.c927810150@nixpkgs.nixlore.dev>
In-Reply-To: <139549@nixpkgs.nixlore.dev>
References: <139549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139549#issuecomment-927810150
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste @fps @mitchmindtree @magnetophon Is there a reason to still keep Ardour 5.x in nixpkgs?


Edit:

The 3a77caa41907e1124709c29398380e2b5772d615 reads:

 > We leave Ardour 5 in, since Ardour 6 has a new latency compensation algorithm, so your mixes might end up sounding different in the new version.

Is that still the case @magnetophon ?
