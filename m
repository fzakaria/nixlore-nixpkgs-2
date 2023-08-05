From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Sat, 05 Aug 2023 22:26:26 +0000
Message-ID: <245736.c1666625799@nixpkgs.nixlore.dev>
In-Reply-To: <245736@nixpkgs.nixlore.dev>
References: <245736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245736#issuecomment-1666625799
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I've already mentioned the required upstream MR to fix this in Matrix, and I intend to make a PR imminently (after this build finishes and I test it)

Basically it was a bad backport in https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/4959 with the fix in https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/5083
