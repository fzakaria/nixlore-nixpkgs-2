From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: remove gstmicrodns
Date: Wed, 26 Apr 2023 22:05:22 +0000
Message-ID: <226503.c1524101183@nixpkgs.nixlore.dev>
In-Reply-To: <226503@nixpkgs.nixlore.dev>
References: <226503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226503#issuecomment-1524101183
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a upstream issue for opting out of the quoeries.

Yes, https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/issues/1090 (already linked in the PR). Currently it's not even possible (https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/721#note_253085), even if every application would be changed. 

> Is a release note needed

There do not seem to be any public users of this (from a quick GitHub search) and it was added fairly recently. I don't think anyone uses this. If you think differently I can add a release note.

> Other distros don't disable this

Debian and its downstreams do (https://salsa.debian.org/gstreamer-team/gst-plugins-bad1.0/-/blob/master/debian/rules#L36). I haven't checked others.
