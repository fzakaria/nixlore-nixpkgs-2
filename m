From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 09 May 2023 16:35:07 +0000
Message-ID: <229898.c1540507523@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1540507523
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We will probably want to apply it to all gcc versions.
> 
> Are you sure we want this? ... and as for 12 we have a particular motivation to want it to be reproducible (e.g. we use this to build our installation media), it seems most conservative not to also apply it to the older versions?

Out of curiosity who do you mean by "we"? I would normally expect all the `nixpkgs` packages should be determinitstic. The change is very safe and well-contained. If you are not comfortable of doing it I can also it to over gcc versions as a separate PR.

> I'd like to follow upstream as much as possible

`gcc` is an example of very mangled packages in `nixpkgs` compared to what upstream suggests doing. I would say this patch does not make anything worse.
