From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Fri, 11 Dec 2020 13:11:39 +0000
Message-ID: <105674.c743184624@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-743184624
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed a tweaked version of the patched appimage based package.

In this version of the package, I just drop the `git-remote-rad` helper directly in the users path, meaning they don't need to mess around with shell profiles. This is a nicer experience, but does mean that the prominent  instructions in the app to do this are now wrong:

![image](https://user-images.githubusercontent.com/6689924/101907414-d5b07800-3bba-11eb-8a6f-04c8882e004a.png)

I could also patch the `git-remote-rad` binary that gets dropped into the home dir, but decided not to since it would make the package a bit messy, happy to change this if people want.
