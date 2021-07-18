From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Sun, 18 Jul 2021 09:49:34 +0000
Message-ID: <127461.c882030573@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-882030573
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a patch that no longer requires us to depend on both at build time. Not sure if it's the best way to do it, I'm not super experienced with meson, but it does the job.

I'll try opening an upstream MR with that patch too that can hopefully be in for the next release, provided what I'm doing there actually makes sense :sweat_smile: 

---

And it's been [merged](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/merge_requests/934) upstream for the next release!
