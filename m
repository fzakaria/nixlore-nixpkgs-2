From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM not following default shell
Date: Mon, 04 Apr 2022 15:05:58 +0000
Message-ID: <167091.c1087673500@nixpkgs.nixlore.dev>
In-Reply-To: <167091@nixpkgs.nixlore.dev>
References: <167091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167091#issuecomment-1087673500
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see what's going on.

So `g-s-d` means `gnome-settings-daemon` here. elementary used to use a fork, but is it still the case? @bobby285271 

The docs just say `gnome-settings-daemon >= 3.27`.

https://github.com/elementary/greeter/tree/2f83a9f86f1861fa91959b5fa27138880a7ef8b5

There is this repo with newer activity: https://github.com/elementary/settings-daemon

In any case, we can try to remove bash and see if the issue described in https://github.com/NixOS/nixpkgs/commit/c134f6443a6a595b665f749fb79df8cd2519c029 occurs again.
