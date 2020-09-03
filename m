From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-rtsp-server has double prefix in it's .pc file
Date: Thu, 03 Sep 2020 08:56:04 +0000
Message-ID: <96946.c686352713@nixpkgs.nixlore.dev>
In-Reply-To: <96946@nixpkgs.nixlore.dev>
References: <96946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96946#issuecomment-686352713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch won't apply. But I managed to apply a different fix based on a common fix to other gst plugins, at https://github.com/NixOS/nixpkgs/pull/97003 .
