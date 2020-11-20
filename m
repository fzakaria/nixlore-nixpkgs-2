From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webcamoid: can't create virtual webcam
Date: Fri, 20 Nov 2020 00:03:02 +0000
Message-ID: <104296.c730713379@nixpkgs.nixlore.dev>
In-Reply-To: <104296@nixpkgs.nixlore.dev>
References: <104296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104296#issuecomment-730713379
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to have one of the two supported virtual camera modules loaded for it to work: https://github.com/webcamoid/webcamoid/wiki/Virtual-camera-support

v4l2loopback is in nixpkgs, and this is an issue for the other: https://github.com/NixOS/nixpkgs/issues/84889
