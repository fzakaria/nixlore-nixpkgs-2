From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager: init at 0.5.0
Date: Tue, 07 Dec 2021 10:08:44 +0000
Message-ID: <136693.r824989688@nixpkgs.nixlore.dev>
In-Reply-To: <136693@nixpkgs.nixlore.dev>
References: <136693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136693#pullrequestreview-824989688
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Interesting project, thanks for your port.

Built on x86_64-linux, aarch64-linux and x86_64-darwin.

Copying `${pkgs.matrix-alertmanager}/libexec/matrix-alertmanager/deps/matrix-alertmanager/.env.default` into workdir.
Startup yields:
```
No window or document object: WebRTC is not supported in this environement
initialization failed
```
