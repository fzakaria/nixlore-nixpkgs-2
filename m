From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 24 Jul 2024 10:29:36 +0000
Message-ID: <225743.c2247544200@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2247544200
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure it helps for debugging (it didn’t for Guibou), but in my case I have a quite strange behavior (I have the exact same laptop as @guibou, we checked together):

When I open a page for conferencing, I’m proposed two cameras. One "Dummy something" and one "INPI Camera". I usually (does not seem consistent but it’s hard to always keep track) need to enable somehow the *two* cameras to have something work (it’s not trivial to do depending on the page / the browser, sometimes I’m forced to permanently allow a camera to be able to do it).
But it’s not working all the times, and it "seems" to depend on the order in which the cameras are allowed too.

So usually I manage to have something work, but not "trivially" and I’m regularly forced to do some magical manipulations
