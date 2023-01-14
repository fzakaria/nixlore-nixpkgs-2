From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:51:51 +0000
Message-ID: <210786.c1382967015@nixpkgs.nixlore.dev>
In-Reply-To: <210786@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#issuecomment-1382967015
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, I'm aware of it, but it'd introduce some complexities in the code (having to walk the AST, figure out where to put comments based on that, etc.) that I'd rather not deal with unless I really had to. So that's why I propose *not* doing that, unless others disagree. 😄
