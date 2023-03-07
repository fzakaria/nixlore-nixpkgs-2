From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Tue, 07 Mar 2023 14:08:53 +0000
Message-ID: <218859.c1458238465@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1458238465
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix shell github:NixOS/nixpkgs/<commit>#mpv

That'd use ffmpeg built without the cudaSupport flag. Unless nvcuvid is one of the "impurely deployed" libraries (go into /run), neither ffmpeg nor MPV would know about it
