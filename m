From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum: broken on master because of dnspython update
Date: Sat, 29 Aug 2020 09:15:26 +0000
Message-ID: <96477.c683263035@nixpkgs.nixlore.dev>
In-Reply-To: <96477@nixpkgs.nixlore.dev>
References: <96477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96477#issuecomment-683263035
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh why should electrum being slow to upgrade cause an old version to be shipped in nixpkgs? I think the Electrum derivation should definitely mirror the requirements.txt from Electrum upstream, which has the version bound set correctly.
