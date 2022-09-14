From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: patch nvcodec to check opengl path
Date: Wed, 14 Sep 2022 22:20:52 +0000
Message-ID: <190023.c1247358834@nixpkgs.nixlore.dev>
In-Reply-To: <190023@nixpkgs.nixlore.dev>
References: <190023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190023#issuecomment-1247358834
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the only change this PR does is add a duplicate to a library call that was already there, I don't think this will break macos more than it already was. At least the `x86_64-macos` failure seems to be upstream in `librsvg`.
