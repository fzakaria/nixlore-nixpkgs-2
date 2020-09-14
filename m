From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nm-applet: starts the applet with Appindicator support
Date: Mon, 14 Sep 2020 21:33:57 +0000
Message-ID: <98004.c692326525@nixpkgs.nixlore.dev>
In-Reply-To: <98004@nixpkgs.nixlore.dev>
References: <98004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98004#issuecomment-692326525
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the difference if this is used in an environment without appindicator support?
> For example, I don't need this in Pantheon. Should this instead be turned into an option?

(I have edited your message above by accident :( but restored it from the e-mail, sorry)

I have tested on Fluxbox, Awesome, Xfce, Mate and Enlightenment. Works normally on all of them with the `--indicator`. My conclusion is that it does not need to be a module option. It can always be turned on.
