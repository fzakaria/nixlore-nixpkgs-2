From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: enable webrtc
Date: Wed, 03 May 2023 18:06:40 +0000
Message-ID: <229705.c1533488293@nixpkgs.nixlore.dev>
In-Reply-To: <229705@nixpkgs.nixlore.dev>
References: <229705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229705#issuecomment-1533488293
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a go at the nixpkgs-review command. I'm on Darwin, and a lot of things are failing, but they appear to be failing for unrelated reasons to this change. E.g. rpiplay fails because it uses SOL_TCP and that's a Linux thing. This is unsurprising because that derivation is clearly designed to work on raspberry pis.
