From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Tue, 17 Jan 2023 14:25:20 +0000
Message-ID: <208949.c1385507522@nixpkgs.nixlore.dev>
In-Reply-To: <208949@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#issuecomment-1385507522
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm currently running into some problems where `cargo-make`(the tool used by espanso for building, which allows enabling Wayland support) needs to fetch a dependency at build-time, but network access is disabled and we've already fetched deps by the time that step happens. Any ideas on how to fix this?

This is the log I have from the build
[espanso.log](https://github.com/NixOS/nixpkgs/files/10435944/espanso.log)
