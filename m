From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/stdenv: Move non-stdenv hooks out of stdenv chapter
Date: Thu, 13 Oct 2022 13:44:55 +0000
Message-ID: <195796.c1277640124@nixpkgs.nixlore.dev>
In-Reply-To: <195796@nixpkgs.nixlore.dev>
References: <195796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195796#issuecomment-1277640124
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be much easier (also on the eyes) to make a dedicated section.

Good point.

I've moved them around so that the stdenv built-in ones don't need qualification. I haven't moved them into a subsection because that leads to a nesting level that's hard to link because we apparently don't render clickable anchors for those.

All the other ones are in the hooks reference now, because they're not _part of_ stdenv and that part was getting out of hand.

Both places refer to one another, and I think it's ok to make the split because the built-in ones are just stdenv behaviors as far as stdenv users are concerned. Being hooks is just an implementation detail.
