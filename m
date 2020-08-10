From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: change doCheck default to true
Date: Mon, 10 Aug 2020 06:52:35 +0000
Message-ID: <94632.c671192708@nixpkgs.nixlore.dev>
In-Reply-To: <94632@nixpkgs.nixlore.dev>
References: <94632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94632#issuecomment-671192708
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were seven additional packages using `buildGoModule` since I opened this PR, we will probably have a couple that passed ofborg prior to this but get merged after this change and end up broken. I'll keep checking for the next couple of weeks.
