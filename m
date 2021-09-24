From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 24 Sep 2021 23:55:56 +0000
Message-ID: <139174.r763532375@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#pullrequestreview-763532375
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few initial comments that hopefully are helpful. You should really listen to @happysalada about using sockets as an easy out for passwords... though we still need to deal with the JWT stuff.

Oh and are you going to configure a reverse proxy for the sysadmin, or let them handle that themselves? If you leave it to the sysadmin please document what is required. Links to upstream documentation are a bonus.

Don't hesitate to ask for help if needed.
