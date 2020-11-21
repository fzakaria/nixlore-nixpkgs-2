From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: Fix screen sharing with Chromium
Date: Sat, 21 Nov 2020 18:50:38 +0000
Message-ID: <104504.c731620478@nixpkgs.nixlore.dev>
In-Reply-To: <104504@nixpkgs.nixlore.dev>
References: <104504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104504#issuecomment-731620478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot work on this at the moment.

For the systemd service, I would just move them to a separate derivation output and add it to the systemd option in the module optionally.
