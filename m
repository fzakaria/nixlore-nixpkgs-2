From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Mon, 04 Jan 2021 13:00:41 +0000
Message-ID: <108032.c753961558@nixpkgs.nixlore.dev>
In-Reply-To: <108032@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#issuecomment-753961558
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this remove the ability to enable certain dependencies dynamically at runtime, which is (I assume) the whole point of systemd's use of `dlopen`?

Also, all this grep magic seems hard to maintain. Wouldn't it be simpler to use a regular patch?
