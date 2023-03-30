From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Thu, 30 Mar 2023 15:13:04 +0000
Message-ID: <218859.c1490482160@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1490482160
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3JlOy-PYCCKUi can you
- [ ] verify if the problem is gone with https://nixpk.gs/pr-tracker.html?pr=217044 being merged? If it's not there must some libs we forgot to patchelf, and we should just migrate ffmpeg from `addOpenGLRunpath` to `cudaPackages.autoAddOpenGLRunpathHook`
