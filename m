From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: add mdevctl to path
Date: Sun, 01 Oct 2023 14:47:03 +0000
Message-ID: <258379.r1651916256@nixpkgs.nixlore.dev>
In-Reply-To: <258379@nixpkgs.nixlore.dev>
References: <258379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258379#pullrequestreview-1651916256
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

seems like you need to include it, potentially as `mdevctl ? null` if it makes sense that it's optional
