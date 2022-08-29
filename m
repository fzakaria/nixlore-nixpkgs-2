From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Mon, 29 Aug 2022 07:50:09 +0000
Message-ID: <188774.c1229909416@nixpkgs.nixlore.dev>
In-Reply-To: <188774@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#issuecomment-1229909416
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good, it looks like they have a simple REST endpoint where we can get all the info we need ([[1]](https://zoom.us/rest/download?os=linux), [[2]](https://zoom.us/rest/download?os=mac)) without HTML-munging let alone JS-munging or Selenium or whatever... fixing update.sh should be easy too.

Should I make it update versions and hashes for all platforms, or is there a reason it's only supposed to do an update for the platform it's being run on?
