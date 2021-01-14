From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Thu, 14 Jan 2021 10:54:45 +0000
Message-ID: <103981.c760119903@nixpkgs.nixlore.dev>
In-Reply-To: <103981@nixpkgs.nixlore.dev>
References: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981#issuecomment-760119903
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this. `getcap` returned exactly the same as @Enteee. Only after applying workaround does usb redirection work.
