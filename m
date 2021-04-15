From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gems: Added mime info path for mimemagic
Date: Thu, 15 Apr 2021 18:41:24 +0000
Message-ID: <117702.c820650904@nixpkgs.nixlore.dev>
In-Reply-To: <117702@nixpkgs.nixlore.dev>
References: <117702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117702#issuecomment-820650904
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a revert. This only added a duplicate redundant entry, which broke the eval.
