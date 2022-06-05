From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: fix cross compilation
Date: Sun, 05 Jun 2022 11:13:01 +0000
Message-ID: <176374.c1146785496@nixpkgs.nixlore.dev>
In-Reply-To: <176374@nixpkgs.nixlore.dev>
References: <176374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176374#issuecomment-1146785496
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Maybe) supersedes https://github.com/NixOS/nixpkgs/pull/175996, as the root cause is the configure script only accepts a custom ar if the absolute path is provided in $AR.
