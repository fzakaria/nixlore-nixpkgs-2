From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Tue, 15 Sep 2020 10:02:20 +0000
Message-ID: <97242.c692612547@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-692612547
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this is what #98009 is about

I don't think so. That issue is about GTK theming, which is built in to Qt. The problem is with external themes, like the Breeze theme that comes with Plasma. Breeze will be built with Qt 5.12, so a Qt 5.15 application can't load it.
