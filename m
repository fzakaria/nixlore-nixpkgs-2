From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dodo: init at 2022-08-13
Date: Sat, 13 Aug 2022 15:46:29 +0000
Message-ID: <186415.r1071974302@nixpkgs.nixlore.dev>
In-Reply-To: <186415@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415#pullrequestreview-1071974302
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you need to wrap the executable with [prerequisites](https://github.com/akissinger/dodo#prerequisites), otherwise it won't work for if, for instance, `notmuch` is not installed.
