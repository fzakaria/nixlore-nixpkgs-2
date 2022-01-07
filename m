From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strawberry complains about missing gstreamer plugins
Date: Fri, 07 Jan 2022 09:56:19 +0000
Message-ID: <153595.c1007277248@nixpkgs.nixlore.dev>
In-Reply-To: <153595@nixpkgs.nixlore.dev>
References: <153595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153595#issuecomment-1007277248
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try rebuilding with `gst-plugins-bad` added to `buildInputs` to see if that fixes it? Alternatively, does it work when you switch the backend in the application to VLC (no rebuilding needed)?
