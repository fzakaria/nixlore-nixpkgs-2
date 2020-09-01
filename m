From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Tue, 01 Sep 2020 23:19:20 +0000
Message-ID: <96708.c685183535@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-685183535
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have zero real idea what's actually going on, but my wild guess is either the `(/nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox:12751): Gtk-WARNING **: 19:14:36.971: cannot open display: :0` error, or whatever is causing _that_ error, crashes a tab, and then the other errors about failures to communicate with that tab. On the other hand, didn't firefox have a different UI for when a tab crashes? So I don't think that`s correct.
