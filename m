From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 03 May 2022 17:51:45 +0000
Message-ID: <147986.c1116380884@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1116380884
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to get this in as it is, this needs to go to staging. Since the gtk3 change is only in staging anyway, maybe it makes most sense to just send this all to staging for now.

It's also possible to factor out the gfortran change and send the rest to master, but it'll only work after staging goes to master anyway.
