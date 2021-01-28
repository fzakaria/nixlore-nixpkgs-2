From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser tab crashes on certain websites
Date: Thu, 28 Jan 2021 15:36:20 +0000
Message-ID: <108227.c769169473@nixpkgs.nixlore.dev>
In-Reply-To: <108227@nixpkgs.nixlore.dev>
References: <108227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108227#issuecomment-769169473
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream here - yep, it's that, and essentially a bug in QtWebEngine 5.15.2. There's a workaround in qutebrowser v2.0.0 (which I just released), but (as mentioned over there) you can also add `disable-features=InstalledApp` to `qt.args` as a workaround with older qutebrowser versions.
