From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 17:20:47 +0000
Message-ID: <243777.c1658825430@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658825430
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I still think the easiest way is to just write a patch. All we really need is 

```patch
-find_package(Vulkan 1.3.256 REQUIRED)
+find_package(Vulkan 1.3.250 REQUIRED)
```

And it's going to fail cleanly, it's going to be very evident what it does, and it's going to be very evident why it's there.
