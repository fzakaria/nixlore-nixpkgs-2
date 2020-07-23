From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Thu, 23 Jul 2020 09:54:35 +0000
Message-ID: <93489.c662918897@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-662918897
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with only the integrated GPU, I'm seeing much better gaming performance.

That's not surprising considering nouveau is mostly written mostly by reverse engineering, while amdgpu is officially supported by AMD.

> is there something else I could try?

Well, I don't see you doing anything wrong and I would expect Mesa to pick up the correct driver, nouveau, so I would try opening an issue in the Mesa tracker.
