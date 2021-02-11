From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: disable runtime cpu detection on darwin
Date: Thu, 11 Feb 2021 17:09:24 +0000
Message-ID: <112685.c777648408@nixpkgs.nixlore.dev>
In-Reply-To: <112685@nixpkgs.nixlore.dev>
References: <112685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112685#issuecomment-777648408
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes compilation to fail on `aarch64-darwin`. Another option is to put it in #105026, but that PR is already massive.
