From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: init at 1.3.0
Date: Mon, 04 Jan 2021 20:47:13 +0000
Message-ID: <108388.r561333145@nixpkgs.nixlore.dev>
In-Reply-To: <108388@nixpkgs.nixlore.dev>
References: <108388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108388#pullrequestreview-561333145
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should probably create a wrapper here to make sure that `valgrind` can be found even if it's not installed globally or in a local profile.
