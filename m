From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Sun, 15 Nov 2020 10:27:21 +0000
Message-ID: <102355.c727547674@nixpkgs.nixlore.dev>
In-Reply-To: <102355@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#issuecomment-727547674
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should make sure all our udev rules of all our packages are compatible before we can merge this. Due to the breaking changes in the handling of bind and unbind events.
