From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Wed, 16 Aug 2023 14:52:42 +0000
Message-ID: <234463.c1680767009@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1680767009
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to create an RFC and then slowly move everything to the same format. Because if we do this here now to my understanding everyone that overrides a package needs to then find out which one they need to change to and then potentially change again if we would unify it over whole nixpkgs later. Also if we slowly unify to one directly you would instantly know how you need to update your code because there is only one convention then.
