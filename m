From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 07:22:54 +0000
Message-ID: <168748.c1099923803@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#issuecomment-1099923803
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've copied `autoAddOpenGLRunpath` approach over from https://github.com/NixOS/nixpkgs/pull/168755 and rebuilt the derivation: all seems fine, `/run/opengl-driver/lib` in place, `ldd` has no complaints.

Also re-runing [CI](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/399).
