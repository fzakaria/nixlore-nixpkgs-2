From: "dlouwers" <dlouwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Tue, 28 Nov 2023 13:08:45 +0000
Message-ID: <243671.c1829809289@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1829809289
X-GitHub-Login: dlouwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, virtualbox is enabled in the configuration. `VBoxService --foreground` is running as root, but no `VBoxClient`.
