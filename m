From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] convert some varlists in option docs to MD
Date: Thu, 21 Jul 2022 13:05:29 +0000
Message-ID: <182098.c1191461451@nixpkgs.nixlore.dev>
In-Reply-To: <182098@nixpkgs.nixlore.dev>
References: <182098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182098#issuecomment-1191461451
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could port definition lists to the md-to-xml converter script with little trouble should that become necessary. didn't do that originally because every extension we add limits our choice of markdown processor for the option docs, and from what we could tell it seems that pandoc was not favored for this task? (not entirely sure about that though)
