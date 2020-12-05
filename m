From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firefox wrapper preserve addon settings
Date: Sat, 05 Dec 2020 17:15:05 +0000
Message-ID: <105985.c739322864@nixpkgs.nixlore.dev>
In-Reply-To: <105985@nixpkgs.nixlore.dev>
References: <105985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105985#issuecomment-739322864
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is what I had in mind. However, i do not really like the `12345@`, in the implementaion I currently use I add an attr to fetchFirefoxAddon that allows me to specify the `extid` myself
