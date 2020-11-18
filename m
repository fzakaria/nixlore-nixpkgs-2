From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad-1.18.0 does not build on Darwin
Date: Wed, 18 Nov 2020 00:06:07 +0000
Message-ID: <104062.c729289018@nixpkgs.nixlore.dev>
In-Reply-To: <104062@nixpkgs.nixlore.dev>
References: <104062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104062#issuecomment-729289018
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kfiz Thanks, I hadn't found that override, that's what I needed to know.
> 
> This might fix it, give it a try: PR #104098

build continues as expected, yet leads to
```
un-time dependency gudev-1.0 found: NO (tried pkgconfig and framework)

sys/v4l2codecs/meson.build:12:0: ERROR: Dependency "gudev-1.0" not found, tried pkgconfig and framework
```
