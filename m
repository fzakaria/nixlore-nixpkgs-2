From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve error from `stdenv` when `srcs` is used with colliding directories
Date: Sat, 21 Jan 2023 11:33:32 +0000
Message-ID: <211910.c1399233900@nixpkgs.nixlore.dev>
In-Reply-To: <211910@nixpkgs.nixlore.dev>
References: <211910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211910#issuecomment-1399233900
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only now realizing this doesn't give the error output I was hoping in the problematic cases... :man_facepalming: I'm going to have to include an explicit check.
