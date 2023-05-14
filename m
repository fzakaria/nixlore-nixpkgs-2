From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.2.10 -> 5.0.5
Date: Sun, 14 May 2023 02:20:55 +0000
Message-ID: <231355.c1546790775@nixpkgs.nixlore.dev>
In-Reply-To: <231355@nixpkgs.nixlore.dev>
References: <231355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231355#issuecomment-1546790775
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unfortunately not. Leaving the gems for the groups test and development in the Gemfile results in an error of Nix that the Gem `ffi` can't be found. Removing both groups solves that problem but it makes Redmine unable to start.
