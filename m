From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoconf: build offline html documentation
Date: Sun, 08 May 2022 22:47:28 +0000
Message-ID: <172103.c1120500344@nixpkgs.nixlore.dev>
In-Reply-To: <172103@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103#issuecomment-1120500344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could potentially cause an infinite recursion and I am not convinced we should draw texinfo into such a core package by default.
