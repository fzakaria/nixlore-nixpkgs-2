From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 19:01:21 +0000
Message-ID: <133431.c1053646840@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-1053646840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL to build my entire workstation's NixOS from source, I need a c6a.32xlarge from AWS and ~90GB of free disk space. In other words, I'm currently writing this comment from a NixOS using glibc 2.34.

Since that's also working perfectly fine, I'd say that this PR has reached a reasonably stable state. @jonringer I guess it'd make sense to cancel the jobset again and start a new eval with the current state.

As soon as everything else is sorted out, I'd be fine with merging :)
