From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-3_4, mongodb-3_6: drop
Date: Tue, 10 Jan 2023 21:21:08 +0000
Message-ID: <207382.c1377880351@nixpkgs.nixlore.dev>
In-Reply-To: <207382@nixpkgs.nixlore.dev>
References: <207382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1377880351
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the best way to tackle this?
I just tested this in a VM with an older commit (677ed08a50931e38382dbef01cba08a8f7eac8f6) with the older `mongodb` and a more recent commit with the newer `mongodb-4_2`. 
Unfortunately even the update from `3_4` to `4_2` breaks the database. Should we add a check for `stateVersion` and a warning to first backup the database?

I just feel a release note isn't enough, since every user who updates to `23.05` will break their unifi installation.
