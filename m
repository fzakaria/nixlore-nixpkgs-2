From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Tue, 31 Oct 2023 20:43:37 +0000
Message-ID: <258341.c1788002218@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1788002218
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find an open issue about it, so I figured I'd start by asking here: Do you intend to support macOS (atop ARM64) in the future? I thought that with _bruno_ being an Electron-based application that it would be easier to provide such support for multiple platforms, but that's just me guessing about what it takes to do so.

I am trying to package it from source but I am stuck in issues related to package-lock.json that depends on a upstream fix. So far we are packaging from binary.

When packaging from source MacOS will be supported by consequence AFAIK.

EDIT: PR link https://github.com/NixOS/nixpkgs/pull/261139
