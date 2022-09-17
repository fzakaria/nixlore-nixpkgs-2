From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 1.0.0 -> 1.1.0
Date: Sat, 17 Sep 2022 20:18:19 +0000
Message-ID: <191550.c1250134663@nixpkgs.nixlore.dev>
In-Reply-To: <191550@nixpkgs.nixlore.dev>
References: <191550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191550#issuecomment-1250134663
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, but I can reproduce it. I was running it with `runInUwsgi = false;` , which works fine. Maybe the uwsgi part in the nixos module needs to be overhauled as well.
