From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add vulkanLayers option and default it to device-select, overlay
Date: Thu, 20 Oct 2022 18:38:22 +0000
Message-ID: <196310.c1285981741@nixpkgs.nixlore.dev>
In-Reply-To: <196310@nixpkgs.nixlore.dev>
References: <196310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196310#issuecomment-1285981741
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I found some upstream bugs in device-select but they mostly only apply to people on 3+ GPU systems which is rare, and I still think it's better to have this in since the majority of systems with 1 or 2 GPUs work fine. It's not any worse than not having it.

<https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/19101>
