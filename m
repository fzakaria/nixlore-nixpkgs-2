From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 19:15:39 +0000
Message-ID: <135607.c905805072@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905805072
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those files are compiled from source on compiling process of wxPython. In the compiling process those file should have set the rpath, but that is not happening. Something like in this bug report https://github.com/wxWidgets/Phoenix/issues/423
