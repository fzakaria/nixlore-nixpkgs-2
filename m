From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Sun, 04 Apr 2021 16:14:51 +0000
Message-ID: <107099.r627553214@nixpkgs.nixlore.dev>
In-Reply-To: <107099@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#pullrequestreview-627553214
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The reason CI is failing is because `pkgconfig` should be `pkg-config`. If you fix this I'm fairly sure it'll pass.
