From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: use ghostscript-fonts for letter avatars
Date: Tue, 21 Sep 2021 21:12:53 +0000
Message-ID: <138823.c924388057@nixpkgs.nixlore.dev>
In-Reply-To: <138823@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823#issuecomment-924388057
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that imageMagickBig is also used for cropping user-uploaded images? Can it be talked into cropping a Postscript file in a way that feeds arbitrary user authored Postscript to Ghostscript?

@7c6f434c I wouldn't be able to answer that without auditing the Discourse source, but I'm guessing you are asking because you expect this to be a bad security vulnerability. Maybe I should change this to just be documentation for how someone could go about enabling the local avatar letter creation, if they really want that. By default, Discourse is configured to ask the external Discourse CDN to make letter avatars for you.
