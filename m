From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 19:35:52 +0000
Message-ID: <230623.c2062078747@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2062078747
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also FYI Wazuh currently does not support collecting logs from `journald` (which seems to be nixos's primary way of system logging?), but looks planned in the immediate future https://github.com/wazuh/wazuh/issues/12862
