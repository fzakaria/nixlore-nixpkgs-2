From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Sat, 13 Mar 2021 11:02:31 +0000
Message-ID: <116007.r611588180@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#pullrequestreview-611588180
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @bb2020 correct, I'm pretty sure you also need chrome://flags/#ignore-gpu-blocklist on Linux.

Shouldn't be required anymore, that's why we have `--enable-accelerated-video-decode` now.

> General question: Are people ok with enabling this by default?

Yeah, I'd enable `vulkanSupport` by default and drop `google-chrome-vulkan`, it should only be a matter of time anyway.
