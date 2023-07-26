From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Wed, 26 Jul 2023 13:41:24 +0000
Message-ID: <237978.c1651836329@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1651836329
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try `WAYLAND_DEBUG=1 code --verbose`, it'll be very spammy but might show if there was a problem with the wayland protocol just before the crash
