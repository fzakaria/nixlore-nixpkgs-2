From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Thu, 16 Mar 2023 02:24:31 +0000
Message-ID: <220435.c1471183822@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1471183822
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this is basically the same as having a `stdenv.isCross` which we decided against,

Do you have a pointer to the discussion?

My understanding was that `stdenv.isCross` doesn't exist because "is cross compiling" is vague and not everybody agrees on what it means (or that it means anything useful at all).

Does anybody think `buildPlatformCanExecuteHostPlatform` means something other than `stdenv.buildPlatform.canExecute stdenv.hostPlatform`?  If so, what?
