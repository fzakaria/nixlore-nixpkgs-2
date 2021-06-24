From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinywl: init at 0.14.0
Date: Thu, 24 Jun 2021 13:34:01 +0000
Message-ID: <128011.r691743922@nixpkgs.nixlore.dev>
In-Reply-To: <128011@nixpkgs.nixlore.dev>
References: <128011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128011#pullrequestreview-691743922
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, I have only two minor nitpicks if you don't mind.

And just for the record: Upstream isn't too keen on seeing this packaged: https://github.com/swaywm/wlroots/issues/1827#issuecomment-533924798 (not sure if that has changed).

But I do agree that it can be helpful. Maybe, as a compromise, we should use `longDescription` to state that this is not intended for end users and that they shouldn't make any bug reports (especially no feature requests)?
