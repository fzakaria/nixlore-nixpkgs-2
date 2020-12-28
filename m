From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.6.18 -> 0.7.0
Date: Mon, 28 Dec 2020 16:15:40 +0000
Message-ID: <107751.c751769480@nixpkgs.nixlore.dev>
In-Reply-To: <107751@nixpkgs.nixlore.dev>
References: <107751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107751#issuecomment-751769480
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build output from @SuperSandro2000 (I took the liberty to hide the comment because the output was pretty long, hope no one minds) this seems to be another instance of nondeterminism in rav1e that causes some tests to fail (I've already seen a similar failure once before but the chances are luckily low - I'll try to have a look if upstream is already aware of this).

I'll try to build rav1e and ffmpeg-full with this, if it works it should be good to go.

@freezeboy any particular reason for this PR (I'm just a bit surprised)? Do you depend on cargo-c and would you be interested in maintaining it?
