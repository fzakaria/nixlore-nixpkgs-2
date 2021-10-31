From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draco: 1.4.1 -> 1.4.3
Date: Sun, 31 Oct 2021 16:01:47 +0000
Message-ID: <143782.c955740964@nixpkgs.nixlore.dev>
In-Reply-To: <143782@nixpkgs.nixlore.dev>
References: <143782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143782#issuecomment-955740964
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I took a quick look at the upstream build files but didn't find any obvious parameter for this. The usual `CMAKE_INSTALL_PREFIX`seems to get mangled somehow. I'll do a bit more digging later and open an issue upstream.
