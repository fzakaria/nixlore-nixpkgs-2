From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheese: add pipewire as a dependency
Date: Fri, 13 Aug 2021 10:55:28 +0000
Message-ID: <133656.c898373064@nixpkgs.nixlore.dev>
In-Reply-To: <133656@nixpkgs.nixlore.dev>
References: <133656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133656#issuecomment-898373064
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, could you please make it unconditional dependency and mention that it is needed for GStreamer plug-in in a comment?

I think adding it to individual apps that can make use of it is good enough for now, in the future, it will likely be integrated into one of the gst-plugins-* packages anyway.
