From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 19:32:03 +0000
Message-ID: <115016.c790873056@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790873056
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as reference. No action needed and not need to be part of this PR. I simply want to avoid duplicate work like it happen yesterday.

New dependencies according to `component-packages.nix`:

- aiolyric: #115125
- pyplaato: #115124
- pyrituals: #115119
- mullvad-api: #115113
- pylitterbot: #114388
- pykmtronic: #115129
- faadelays: #115134
- pymazda: #115136
- python-smarttub: #115138
- openwrt-ubus-rpc: #115140
- freebox-api: #113708


Package updates (https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790086395):

- HAP-python: #115087
- Updates Home Assistant dependencies (aiohttp-3.7.4) #115143 (`pytile` is included here)
