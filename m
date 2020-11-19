From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: libva is Linux-only
Date: Thu, 19 Nov 2020 02:36:44 +0000
Message-ID: <104098.c730087495@nixpkgs.nixlore.dev>
In-Reply-To: <104098@nixpkgs.nixlore.dev>
References: <104098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104098#issuecomment-730087495
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably makes sense to pull this into staging at the same time as #103849

Actually, I think we should merge this PR against `master`. The rebuild here turned out much smaller than expected (~300 packages), while the other PR rebuilds 4x more.

This is mostly beacause this only touches `-plugins-bad`, not all of gstreamer.
