From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper.sh, ld-wrapper.sh: unexpand @files
Date: Sat, 16 Sep 2023 16:44:29 +0000
Message-ID: <255496.c1722268070@nixpkgs.nixlore.dev>
In-Reply-To: <255496@nixpkgs.nixlore.dev>
References: <255496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255496#issuecomment-1722268070
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that this broke bison, but on staging it just breaks meson.

edit: With the ld-wrapper temp file as response file, meson builds.
