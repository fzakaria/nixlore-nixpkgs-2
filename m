From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm{8,11}-ce: init at 20.1.0
Date: Wed, 15 Jul 2020 15:25:33 +0000
Message-ID: <93139.c658833932@nixpkgs.nixlore.dev>
In-Reply-To: <93139@nixpkgs.nixlore.dev>
References: <93139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93139#issuecomment-658833932
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre I already had them downloaded and therefor didn't realize that only wasm is included in the core graalvm release. graalpython and truffleruby are their own projects but are vm-compatible on their own release page.

Fixed in the commit I just updated.
