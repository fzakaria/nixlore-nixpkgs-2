From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Wed, 11 May 2022 19:15:21 +0000
Message-ID: <172207.c1124195575@nixpkgs.nixlore.dev>
In-Reply-To: <172207@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#issuecomment-1124195575
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/release-engineers 
I know that this doesn't technically reduce the red number on hydra since emscripten packages don't seem to build there automatically , but it does still seem in the spirit of ZHF to fix the build of at least 3 of the 4 `emscriptenPackages`, since they've all been broken since the upgrade to emscripten 3.
