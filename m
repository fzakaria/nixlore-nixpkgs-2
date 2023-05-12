From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CCache: system wide support
Date: Fri, 12 May 2023 20:03:42 +0000
Message-ID: <227940.c1546226200@nixpkgs.nixlore.dev>
In-Reply-To: <227940@nixpkgs.nixlore.dev>
References: <227940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227940#issuecomment-1546226200
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no easy way to use `ccache` for every package today. It will require special handling around bootstrap packages where a new circular dependency arises: `g++` -> `ccache` -> `g++`.
