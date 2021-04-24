From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nagios: use the correct option to restart on config change
Date: Sat, 24 Apr 2021 15:56:10 +0000
Message-ID: <120537.c826113099@nixpkgs.nixlore.dev>
In-Reply-To: <120537@nixpkgs.nixlore.dev>
References: <120537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120537#issuecomment-826113099
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you want to restart or reload? Generally you shouldn't reload on servers like this because you don't get system updates that way.
