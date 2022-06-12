From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sun, 12 Jun 2022 06:42:29 +0000
Message-ID: <159461.c1153085121@nixpkgs.nixlore.dev>
In-Reply-To: <159461@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#issuecomment-1153085121
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I added libvmaf to `propagatedBuildInputs` and that makes gst-plugins-bad build again. Though I kind of doubt gstreamer actually uses the vmaf support, so additionally we could maybe disable vmaf for it
