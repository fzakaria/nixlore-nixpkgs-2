From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use vendored vulkan-headers to fix build
Date: Thu, 13 Apr 2023 13:26:53 +0000
Message-ID: <225985.r1383413059@nixpkgs.nixlore.dev>
In-Reply-To: <225985@nixpkgs.nixlore.dev>
References: <225985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225985#pullrequestreview-1383413059
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @K900!! I can only see this being a problem if there's portability issues between different headers - but I assume the vulkan ABI is stable.

We can't guarantee what loader is used by the app anyway, so MangoHud already has to assume its stable (also thanks noticing we don't actually need `vulkan-loader` as a dependency!)

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
