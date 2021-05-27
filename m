From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Thu, 27 May 2021 07:11:05 +0000
Message-ID: <114456.c849391879@nixpkgs.nixlore.dev>
In-Reply-To: <114456@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#issuecomment-849391879
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to fix merge conflicts only.

Since I opened this the versions have changed. The current version elasticsearch is 7.13, but some plugins are limited (searchguard goes up to 7.12.1, lemmagen goes up to 7.12). I don't know what's best here: to hold back elasticsearch, or to keep the maximum plugin compatibility.
