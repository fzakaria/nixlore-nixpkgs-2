From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawPlugins: init
Date: Fri, 05 Jun 2020 16:13:27 +0000
Message-ID: <89547.c639603011@nixpkgs.nixlore.dev>
In-Reply-To: <89547@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547#issuecomment-639603011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rename the file to DAW-plugins, to be consistent with the package name.

Done!

> Include all dssi, ladspa, lxvst and vst plugins, because the DAW's usually support all, or most of these, and a lot of plugins include multiple formats in the same repo.

Right. I am going to need help there identifying packages. But, before I make any further changes, I am going to wait a bit for more feedback.

One could be critical and ask *What makes these libraries (they're just `.so`'s) different that they should be in a separate set?*. Maybe a naming scheme would be sufficient, considering a subset is a bit more of a hassle to override.
