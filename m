From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable fails to start with missing libxkbcommon.so.0
Date: Sun, 22 Nov 2020 13:23:26 +0000
Message-ID: <104575.c731747909@nixpkgs.nixlore.dev>
In-Reply-To: <104575@nixpkgs.nixlore.dev>
References: <104575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104575#issuecomment-731747909
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue seems related to #101782

Yes, the `nixos-20.09` channel doesn't yet contain bfa81f72dee6184b32d765f0ce933733dd9d111d but will be automatically updated soon. So this should resolve itself, but please reopen in case something is still broken in a few days.
