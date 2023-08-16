From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Wed, 16 Aug 2023 05:27:06 +0000
Message-ID: <218394.c1679984968@nixpkgs.nixlore.dev>
In-Reply-To: <218394@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#issuecomment-1679984968
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed something: all of the backends definitely have their own buildInputs (i.e. gstreamer probably needs lib-gstreamer-dev), and that is not currently addressed. If someone knows what each of the dependencies are for each backend, I can throw them in.
