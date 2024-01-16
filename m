From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 16 Jan 2024 02:39:21 +0000
Message-ID: <209941.c1892986599@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-1892986599
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good now. Note that I handle the path to `glaxnimate` in a better way now, directly modifying the default path. This way, upgrades will also upgrade this path (unless you changed it yourself), but if you tried before an earlier version that saved the path to glaxnimate, you may need to restore the path to its default value:

![image](https://github.com/NixOS/nixpkgs/assets/2164118/6bca567b-f9f0-435a-897c-6b435467e970)

If you don't, you might get a prompt asking for the path to glaxnimate when you start to use the plugin (cf tutorial in second message).
