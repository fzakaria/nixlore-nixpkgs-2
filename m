From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sushi can't show videos
Date: Wed, 24 Nov 2021 19:54:15 +0000
Message-ID: <89922.c978177368@nixpkgs.nixlore.dev>
In-Reply-To: <89922@nixpkgs.nixlore.dev>
References: <89922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89922#issuecomment-978177368
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I was replying to Wout’s question above regarding a general solution pulling extra plug-ins into gst-plugins-base.

For now, I would be fine with adding everything unconditionally to sushi as mentioned in https://github.com/NixOS/nixpkgs/issues/89922#issuecomment-641293602.

I must have forgotten to test it during the update when I removed libmusicbrainz but forgot to add libsoup:

> org.gnome.NautilusPreviewer[1480843]: Unsatisfied dependency: Soup

Could you try https://github.com/NixOS/nixpkgs/pull/147292
