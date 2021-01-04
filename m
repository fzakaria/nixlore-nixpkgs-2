From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Mon, 04 Jan 2021 05:07:30 +0000
Message-ID: <108262.c753758518@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753758518
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mind telling me what exactly I need to do here? It seems like the default option is `libc`, whereas the strace shows `scudo/lib/libclang_rt.scudo-x86_64.so`. Does this mean that the system is using `scudo` as its memory allocator? If so, do I explicitly set it to `libc`?
