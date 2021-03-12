From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Fri, 12 Mar 2021 17:38:23 +0000
Message-ID: <116007.c797646334@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#issuecomment-797646334
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be enabled by default. Chrome's `flags` disable it by default anyway. Maybe Vulkan version can be a top level, something like `google-chrome-vulkan`.
