From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.enable fails with "Detected unsafe path transition"
Date: Tue, 12 Jan 2021 12:06:11 +0000
Message-ID: <109034.c758613305@nixpkgs.nixlore.dev>
In-Reply-To: <109034@nixpkgs.nixlore.dev>
References: <109034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109034#issuecomment-758613305
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please show permissions and ownership of `/etc`, `/etc/NetworkManager`, `/etc/NetworkManager/system-connections`, and every file inside `/etc/NetworkManager` (`ls -altr /etc/NetworkManager`).

This is likely a bug due to incorrect configuration of `systemd.tmpfiles.rules` that we should fix.
