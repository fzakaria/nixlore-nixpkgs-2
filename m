From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Thu, 28 Apr 2022 23:04:39 +0000
Message-ID: <155058.c1112732343@nixpkgs.nixlore.dev>
In-Reply-To: <155058@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#issuecomment-1112732343
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the merge conflicts and enabled the python bindings in https://github.com/NixOS/nixpkgs/compare/master...kevinmehall:onnxruntime.

I also started looking at updating to onnxruntime 1.11.1 -- looks like that will require a oneDNN version bump, and a patch to make it use preinstalled Abseil instead of downloading it.
