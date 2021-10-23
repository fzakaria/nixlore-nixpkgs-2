From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Sat, 23 Oct 2021 00:45:35 +0000
Message-ID: <140367.c950029082@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-950029082
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build this new version, someone might first need to port [this](https://github.com/ProtonVPN/protonvpn-nm-lib), which seems to be the new service that replaces `protonvpn-cli` (this by looking at the dependencies on both repos).

From there, I would believe this can be built as usual, only will require adapting it. I can try to figure that out, but I really hope someone more knowledgeable in packaging Python stuff could help here.
