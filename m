From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set a proper default value for `services.resolved.fallbackDns`
Date: Tue, 19 Oct 2021 09:16:30 +0000
Message-ID: <114114.c946520849@nixpkgs.nixlore.dev>
In-Reply-To: <114114@nixpkgs.nixlore.dev>
References: <114114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114114#issuecomment-946520849
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant upstream issue: https://github.com/systemd/systemd/issues/494.
Looks like they don't care to change it.

This value only seems to be used as a last resort when the `config.networking.nameservers` isn't set and "if none could be learnt via dhcp or ppp".
