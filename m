From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Sun, 21 Feb 2021 02:36:18 +0000
Message-ID: <113657.c782784635@nixpkgs.nixlore.dev>
In-Reply-To: <113657@nixpkgs.nixlore.dev>
References: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657#issuecomment-782784635
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

What about the case that the perl is used at runtime in a hashbang, and pinned with `patchShebangs`?

In that case, should `perl` be a `buildInputs` or `nativeBuildInputs`?
