From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC Cross Compiler Strip
Date: Wed, 27 Jan 2021 01:35:18 +0000
Message-ID: <109295.c767947936@nixpkgs.nixlore.dev>
In-Reply-To: <109295@nixpkgs.nixlore.dev>
References: <109295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109295#issuecomment-767947936
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah `TARGET_STRIP` & `STRIP` was something I made for this purpose, but never found time to put it at the test. At this point, I rather invest in the real solution which is building GCC itself and the target libraries separately. This will improve and simplify things on so many levels.
