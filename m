From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: remove phases
Date: Thu, 22 Jul 2021 22:07:21 +0000
Message-ID: <131106.c885266503@nixpkgs.nixlore.dev>
In-Reply-To: <131106@nixpkgs.nixlore.dev>
References: <131106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131106#issuecomment-885266503
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only affects the plugin builder, so the name should be changed to `discourse.mkDiscoursePlugin: remove phases` to reflect that. It also changes the behavior in case the plugin source tree contains a configure script or Makefile; to keep closer to the current one, `dontConfigure` and `dontBuild` should default to `false`.
