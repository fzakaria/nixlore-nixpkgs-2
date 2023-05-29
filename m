From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Mon, 29 May 2023 10:44:10 +0000
Message-ID: <233220.c1566947786@nixpkgs.nixlore.dev>
In-Reply-To: <233220@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#issuecomment-1566947786
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested locally that `gst_all_1.gst-plugins-base`, `gst_all_1.gst-plugins-bad` and `SDL2` still build on darwin after removing the mesa buildInputs.
I am now sufficiently convinced we are not fundamentally breaking anything on darwin. Let's leave the rest to @NixOS/darwin-maintainers
