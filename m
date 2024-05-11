From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Sat, 11 May 2024 20:07:40 +0000
Message-ID: <256590.c2106007486@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#issuecomment-2106007486
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll try to push an update this weekend. There’s an issue with man pages that should be fixed on my working branch. I’ve been holding off pushing an update because I’d like to push updates only when the Darwin channel blockers build, but the branch now includes work preparing for the clang 18 update, which is surprisingly disruptive (e.g., it breaks building GCC as well as older versions of clang, and I haven’t finished fixing that out yet).
