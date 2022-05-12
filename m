From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: Pin 4.0.3 for Darwin
Date: Thu, 12 May 2022 09:41:24 +0000
Message-ID: <172676.r970562456@nixpkgs.nixlore.dev>
In-Reply-To: <172676@nixpkgs.nixlore.dev>
References: <172676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172676#pullrequestreview-970562456
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry but I'm a very, very strong no on this. 

It only affects `x86_64-darwin` not `aarch66-darwin` which make this more complicated and `qemu` is now "partially" fixed in `4.1` which means the wrapper would need to be split between the darwin platforms if we want to add `qemu` to the wrapper.

We have not idea how long it will take to update the SDK, I don't think doing this is a good idea for long term maintainability.
