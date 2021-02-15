From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:26:07 +0000
Message-ID: <112682.r590685908@nixpkgs.nixlore.dev>
In-Reply-To: <112682@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#pullrequestreview-590685908
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just a brief look at this. Can you also add a test case for this? I would hate to add more nixos modules that can't be tested automatically / by someone that isn't familiar with the service.

I guess you can start a session with shell script as startup command that executes `upterm session current > /tmp/session-details` before executing a shell in the session. That allows you to read that information and extract the relevant pieces to connect to it from another client.
