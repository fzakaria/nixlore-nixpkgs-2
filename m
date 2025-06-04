From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 04 Jun 2025 11:26:15 +0000
Message-ID: <225743.c2939656281@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2939656281
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@flokli](https://github.com/flokli) The same symptoms there. When I just opened it the first time, it opened up ok with a responsive view of the camera. When I closed it and opened it again, it freezed immediately. Also, when working, if I click to browse saved images / videos and come back, it freezes. The error in journald is the same.
> 
> EDIT: Does not work with the shiny new pipewire 1.4.0 either. So putting my hope into the next libcamera update..
> 
> EDIT 2: Might be the same: https://bugzilla.redhat.com/show_bug.cgi?id=2351057
> 
> Thanks

Not getting these freezes anymore on unstable-small with new release of libcamera. Can open and close gnome camera app with no problem. Picture is laggy and cam seems not to be supported in firefox out of the box, but have to investigate that separately..
