From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix shared folders
Date: Thu, 02 Jun 2022 20:09:17 +0000
Message-ID: <175985.c1145294779@nixpkgs.nixlore.dev>
In-Reply-To: <175985@nixpkgs.nixlore.dev>
References: <175985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175985#issuecomment-1145294779
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code itself shouldn't be a problem since that's in an `#if defined(__linux__)` block but maybe that substitution needs a `stdenv.IsLinux` check?

Looks like it evaluated.
