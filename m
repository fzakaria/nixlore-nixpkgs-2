From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitleeditor: add more gst-plugins
Date: Mon, 07 Dec 2020 07:48:01 +0000
Message-ID: <106076.c739737747@nixpkgs.nixlore.dev>
In-Reply-To: <106076@nixpkgs.nixlore.dev>
References: <106076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106076#issuecomment-739737747
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gstreamer.freedesktop.org/documentation/additional/splitup.html

> gst-plugins-ugly
> 
> A set of plug-ins that have good quality and correct functionality, but distributing them might pose problems. The license on either the plug-ins or the supporting libraries might not be how we'd like. The code might be widely known to present patent problems.
> 
>     Distributors should check if they want/can ship these plug-ins
>     People writing elements should base their code on these elements

So should there be a condition depending on allowUnfree being true for adding ugly plugins?
