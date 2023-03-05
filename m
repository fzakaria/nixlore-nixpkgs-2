From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sun, 05 Mar 2023 12:08:35 +0000
Message-ID: <219400.c1455073205@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1455073205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could @CnTeng test this to see if he indeed gets a better coredump ?

Note it's a mass rebuild and neovim depends on rustc, so it's a long build.
To use this debug info you need additional set up, for example https://github.com/symphorien/nixseparatedebuginfod
