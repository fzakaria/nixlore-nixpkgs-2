From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Better type deprecation messages
Date: Fri, 04 Sep 2020 18:50:16 +0000
Message-ID: <97114.c687321190@nixpkgs.nixlore.dev>
In-Reply-To: <97114@nixpkgs.nixlore.dev>
References: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114#issuecomment-687321190
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I meant that the implementation of `loaOf` and `list` has been replaced with a change of semantics, while `string` continues to work exactly the same, except for the warning.

It was actually cole-h that noticed this in #96042 

> Even though types.loaOf is aliased to types.attrsOf now, I still think this counts as being removed
