From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 6.1.6 -> 6.1.11
Date: Sun, 01 Oct 2023 15:16:14 +0000
Message-ID: <258358.c1742112360@nixpkgs.nixlore.dev>
In-Reply-To: <258358@nixpkgs.nixlore.dev>
References: <258358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258358#issuecomment-1742112360
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to now require `click`.

It is already included in the `propagatedBuildInputs` of platformio and esphome. I am not sure why it doesn't find it.
