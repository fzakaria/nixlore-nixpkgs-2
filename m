From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Tue, 04 Jul 2023 08:14:08 +0000
Message-ID: <241314.c1619759464@nixpkgs.nixlore.dev>
In-Reply-To: <241314@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#issuecomment-1619759464
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens @RaitoBezarius thanks for the helpful feedback! I think I've closed out all your suggestions with some very minor modifications to make the build succeed. I had to leave the `package.json` due to [this failure](https://gist.github.com/GrahamcOfBorg/77965b591af2aef7b6a5c40bb0d08391) as far as I can tell.

(also @adamcstephens love the look of that wrapper -- the new UI is killer for LXD VMs and graphical interaction through SPICE etc. so I'd love to see that fixed. Let me know if you need any help testing or anything!)
