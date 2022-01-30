From: "Darkspirit" <Darkspirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Sun, 30 Jan 2022 00:46:04 +0000
Message-ID: <157061.c1025017226@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1025017226
X-GitHub-Login: Darkspirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.mozilla.org/show_bug.cgi?id=1752431#c10
In your latest log, `/run/opengl-driver/lib/dri/radeonsi_drv_video.so` was found and loaded. Maybe it was just blocked by the RDD (media process) sandbox before?
