From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Tue, 28 Jul 2020 15:35:28 +0000
Message-ID: <93489.c665112264@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-665112264
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the needlessly late reply.

> That's not surprising considering nouveau is mostly written mostly by reverse engineering, while amdgpu is officially supported by AMD.

No, I wasn't comparing AMDgpu to Nouveu, I was comparing it to LLVMPipe.


> Well, I don't see you doing anything wrong and I would expect Mesa to pick up the correct driver, nouveau, so I would try opening an issue in the Mesa tracker.

Thanks you. That's what I'm going to do when I get to that. I might first try to override the drivers with the unstable channel Mesa. If I happen to get Nouveau working that way, I'll leave a message here.

But anyway, It seems be a Mesa issue, not a Nixpkgs one, so no reason to keep this issue open anymore.
