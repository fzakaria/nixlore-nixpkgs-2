From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightspark: ffmpeg_3 -> ffmpeg
Date: Thu, 27 May 2021 19:59:18 +0000
Message-ID: <124330.c849902424@nixpkgs.nixlore.dev>
In-Reply-To: <124330@nixpkgs.nixlore.dev>
References: <124330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124330#issuecomment-849902424
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
> @jchv Would you mind making the changes suggested by @r-rmcgibbo?

Not at all! I wasn't sure if it should be done in a separate PR or not.

Quick question, do you know if there's a way to silence the LLVM issue? Lightspark uses LLVM to do JITing, not anything at compile time (that I am aware of.)
