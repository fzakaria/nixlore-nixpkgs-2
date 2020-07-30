From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-chroot: add cacert
Date: Thu, 30 Jul 2020 23:10:31 +0000
Message-ID: <94264.c666765919@nixpkgs.nixlore.dev>
In-Reply-To: <94264@nixpkgs.nixlore.dev>
References: <94264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94264#issuecomment-666765919
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out that my issues were likely that of a bad libnss3.so or out-of-date ca-bundle.crt being install on my machine.

Not sure if this should be merged, as I believe the default behavior for buildUserFHSEnv will symlink against the system's ca-bundle.crt
