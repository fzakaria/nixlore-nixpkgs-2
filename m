From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libinput: Fix commands
Date: Wed, 08 Jul 2020 15:23:43 +0000
Message-ID: <92715.c655587958@nixpkgs.nixlore.dev>
In-Reply-To: <92715@nixpkgs.nixlore.dev>
References: <92715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92715#issuecomment-655587958
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad! Yeah the issue was it didn't cross compile and it looked like it was just used for tests (which are disabled in cross). But fixing native should take priority over that.
