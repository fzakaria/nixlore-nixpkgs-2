From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 16:24:03 +0000
Message-ID: <255293.c1721543075@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721543075
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
╭ zeph  ~ 7ms
╰─▶ ls /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/
╭────┬────────────────────────────────────────────────────────────────────────────────────┬──────────┬────────┬───────────────╮
│  # │                                        name                                        │   type   │  size  │   modified    │
├────┼────────────────────────────────────────────────────────────────────────────────────┼──────────┼────────┼───────────────┤
│  0 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/MangoHud.x86.json        │ symlink  │  108 B │ 53 years ago  │
│  1 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/MangoHud.x86_64.json     │ symlink  │  111 B │ 53 years ago  │
│  2 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/libMangoApp.x86.json     │ symlink  │  111 B │ 53 years ago  │
│  3 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/libMangoApp.x86_64.json  │ symlink  │  114 B │ 53 years ago  │
│  4 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/vkBasalt.json            │ symlink  │  105 B │ 53 years ago  │
│  5 │ /etc/profiles/per-user/cole/share/vulkan/implicit_layer.d/vkBasalt32.json          │ symlink  │  107 B │ 53 years ago  │
╰────┴────────────────────────────────────────────────────────────────────────────────────┴──────────┴────────┴───────────────╯
```

but I still don't know exactly how it is that "vulkan"/`vulkaninfo` knows to look there...
