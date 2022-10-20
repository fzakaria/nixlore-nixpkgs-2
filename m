From: "jaybosamiya" <jaybosamiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graudit: init at 3.4
Date: Thu, 20 Oct 2022 03:33:52 +0000
Message-ID: <196853.c1284871605@nixpkgs.nixlore.dev>
In-Reply-To: <196853@nixpkgs.nixlore.dev>
References: <196853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196853#issuecomment-1284871605
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just to tick off another checkbox, I decided to build again on an `x86_64-linux` machine, and it seems to fail (graudit's) tests. Not quite sure why. Since this is my first package I'm packaging onto nixpkgs, it is possible I've made some mistake. I'm trying to figure out why and fix things, but if someone sees what is wrong (maybe I've made a naive mistake; my guess is around the `buildInputs`?), then please do let me know. Otherwise, I'll continue trying to fix it.
