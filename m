From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: remove
Date: Fri, 14 Jan 2022 12:07:36 +0000
Message-ID: <105951.c1013063827@nixpkgs.nixlore.dev>
In-Reply-To: <105951@nixpkgs.nixlore.dev>
References: <105951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105951#issuecomment-1013063827
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz coincidentally I started work on this tonight and got fairly far. `onnxruntime` added `onnxruntime_PREFER_SYSTEM_LIB` which works pretty well for a bunch of libraries. There's still things like `re2` which aren't being picked up but things like protobuf, howard-hinnant-date, flatbuffers and nsync (which I packaged) get picked up and used, instead.

Awesome! If you open a PR please tag me.
