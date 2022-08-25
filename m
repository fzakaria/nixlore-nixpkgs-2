From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Thu, 25 Aug 2022 22:16:06 +0000
Message-ID: <188202.c1227813625@nixpkgs.nixlore.dev>
In-Reply-To: <188202@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#issuecomment-1227813625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this doesn't work because `finalPackage` is not overridable.

Oh yes, can't use `.override`, but you should be able to use `.overrideAttrs`.
