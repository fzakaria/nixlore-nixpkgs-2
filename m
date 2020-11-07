From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Sat, 07 Nov 2020 01:47:56 +0000
Message-ID: <101849.c723371740@nixpkgs.nixlore.dev>
In-Reply-To: <101849@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#issuecomment-723371740
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went down a rabbit hole trying to run searx in uWSGI but I finally did it.
This is a must because searx runs in werkzeug by default: it logs every request (including search keywords!) and there is no way to disable logging unless one changes the webserver, of course.
