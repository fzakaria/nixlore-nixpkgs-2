From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: remove link with build libcxxabi
Date: Fri, 26 Aug 2022 17:46:59 +0000
Message-ID: <185766.c1228761827@nixpkgs.nixlore.dev>
In-Reply-To: <185766@nixpkgs.nixlore.dev>
References: <185766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185766#issuecomment-1228761827
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to fix conflicts.

I've only seen this cause `ld` to hang/crash in my Swift build. I've been looking for a repro outside of it, but no luck. Tried some builds for shared libraries, applications, and applications depending on C++ shared libraries, but they all succeed. Not sure what is special about Swift in this case.
