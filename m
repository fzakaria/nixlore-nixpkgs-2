From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbc: enable threads and switch to openblas
Date: Sun, 09 Jan 2022 21:56:39 +0000
Message-ID: <154160.c1008431391@nixpkgs.nixlore.dev>
In-Reply-To: <154160@nixpkgs.nixlore.dev>
References: <154160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154160#issuecomment-1008431391
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just stopped my effort to upgrade or-tools (which required the newer abseil which broke tensorflow-lite). What a mess. I agree that splitting abseil (having tensorflow-lite and or-tools reply on different abseils) seems like a good way forward.
