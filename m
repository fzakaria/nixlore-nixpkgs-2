From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support multiple Mesa versions?
Date: Thu, 01 Sep 2022 20:01:59 +0000
Message-ID: <189340.c1234721317@nixpkgs.nixlore.dev>
In-Reply-To: <189340@nixpkgs.nixlore.dev>
References: <189340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189340#issuecomment-1234721317
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't know why many packages need mesa as build input.  Most should be fine with libglvnd AFAIK.  I believe that's the first step to investigate.  By itself, reducing this would shorten the feedback cycle, regardless of actually supporting multiple versions.
