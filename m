From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 11:40:23 +0000
Message-ID: <99692.c704211388@nixpkgs.nixlore.dev>
In-Reply-To: <99692@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#issuecomment-704211388
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR as is is probably fine. If you want to carry that into a release that sounds fine. I still worry about keeping the feature stable as we effectively now depend on Mozilla and a single fedora maintainer. Given the history with pipewire fedora will probably continue to provide patches. I just hope they'll do it on time as very often they were slower than us in updating the browser when security issues appeared.
