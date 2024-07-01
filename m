From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS is missing virtual camera functionality
Date: Mon, 01 Jul 2024 13:54:26 +0000
Message-ID: <251655.c2200223546@nixpkgs.nixlore.dev>
In-Reply-To: <251655@nixpkgs.nixlore.dev>
References: <251655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251655#issuecomment-2200223546
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can fix to
>
> subject.user == "srghma"

Orrr you could add "video" to that user's "extraGroups", which gives you access to camera devices including the v4l2loopback module which the virtual camera relies on. Then you don't need any of this polkit hackery.
