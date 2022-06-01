From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gstreamer-good: support cross-compilation
Date: Wed, 01 Jun 2022 21:16:36 +0000
Message-ID: <175647.c1144145715@nixpkgs.nixlore.dev>
In-Reply-To: <175647@nixpkgs.nixlore.dev>
References: <175647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175647#issuecomment-1144145715
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Is liborc actually used in gst-plugins-good then? I don't see any reference to it in the diff from diffoscope. It seems like liborc is a JIT compiler of sorts..?</s>

Yes, it's used and in the closure. I'll drop that commit removing it. I wasn't paying enough attention looking at the diffoscope diffs. (Should enable ca-derivations again and start using that for diffing, it's a lot better :smile: )
