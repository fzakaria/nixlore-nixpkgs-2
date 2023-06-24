From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/default-crate-overrides: fix libssh2-sys
Date: Sat, 24 Jun 2023 17:16:02 +0000
Message-ID: <238893.c1605655696@nixpkgs.nixlore.dev>
In-Reply-To: <238893@nixpkgs.nixlore.dev>
References: <238893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238893#issuecomment-1605655696
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might run into issues with the zlib-ng-compat feature
https://github.com/alexcrichton/ssh2-rs/blob/d9a1dfac4b8c09c5437eb477606b82aa4f67b092/libssh2-sys/build.rs#L24-L26

I'm also a bit hesitant because of the comments above
> The system copy of libssh2 is not used by default because it
> can lead to having two copies of libssl loaded at 
> See https://github.com/alexcrichton/ssh2-rs/pull/88
