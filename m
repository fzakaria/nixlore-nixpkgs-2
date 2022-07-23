From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.2731 -> 1.7.3113
Date: Sat, 23 Jul 2022 10:05:44 +0000
Message-ID: <177399.r1048523299@nixpkgs.nixlore.dev>
In-Reply-To: <177399@nixpkgs.nixlore.dev>
References: <177399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177399#pullrequestreview-1048523299
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wxWidgets interface, while it is going to be deprecated, is missing a few _major_ features, basically most debugging, pine, etc.

It isn't ready to replace wxWidgets yet. We can always add a pcsx2-qt package if you want, but I'm going to have to say no for the time being on it replacing wx.
