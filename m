From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 09 May 2023 17:07:22 +0000
Message-ID: <229898.c1540552717@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1540552717
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity who do you mean by "we"?

'NixOS', which is admittedly an ill-defined 'we' :)

> I would normally expect all the `nixpkgs` packages should be determinitstic.

True, I was thinking "let's focus on the currently-widely-used things and not worry about older versions too much"

> The change is very safe and well-contained. `gcc` is an example of very mangled packages in `nixpkgs` compared to what upstream suggests doing. I would say this patch does not make anything worse.

OK, I'll give it a go
