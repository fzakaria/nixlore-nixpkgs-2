From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gstreamermm` fails to build
Date: Tue, 26 Apr 2022 16:29:11 +0000
Message-ID: <170186.c1110003819@nixpkgs.nixlore.dev>
In-Reply-To: <170186@nixpkgs.nixlore.dev>
References: <170186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170186#issuecomment-1110003819
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`obs-gstreamer` does not actually seem to require `gstreamermm` at all. I'm working on a PR now to update `obs-gstreamer` and just have it depend on `gstreamer` and `gst-plugins-base`
