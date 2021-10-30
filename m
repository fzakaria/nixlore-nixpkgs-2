From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Sat, 30 Oct 2021 09:37:32 +0000
Message-ID: <143272.c955181292@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-955181292
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how the security.wrappers work, but simply removing this wrapper just fix the clock widget issue. But it's definitely not a good idea since kwin_wayland is expecting to be real time scheduled.

I have nothing to do with KDE, but I made a few changes to `security.wrappers` in [fedd7cd6](https://github.com/NixOS/nixpkgs/commit/fedd7cd6901646cb7e2a94a148d300f7b632d7e0#diff-03fbf9f534327a96ff2a6a1b6b3aa40a397d3dd9cac950f5af0ed500316b7512). I don't see how this could possibly have affected the clock, but you could try reverting my commits if you think this is related.
