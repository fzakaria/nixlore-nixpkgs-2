From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Wed, 06 Sep 2023 01:32:33 +0000
Message-ID: <253218.c1707518189@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1707518189
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex 

> This would seemingly break the game for GNOME Wayland users with NVIDIA hardware

That's why @getchoo wanted there to be a flag that is disabled by default. It is.

> Significant wrapper slowdown

From the context of milliseconds, sure, it takes longer to start a bash session than it does to launch a binary. Obviously. One is an interpreter, the other is a native instructions.

From the context of using a computer: who cares? 4ms difference? That's 1/4 the time it takes refresh the typical person's display.

Besides, it's opt-in.

---

This PR now includes nothing but the change for the optionals, `waylandSupport` and `shellWrapper`.
