From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Thu, 04 Feb 2021 18:44:27 +0000
Message-ID: <111012.c773524597@nixpkgs.nixlore.dev>
In-Reply-To: <111012@nixpkgs.nixlore.dev>
References: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012#issuecomment-773524597
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic overlay support may be hiding under `CONFIG_OF_DYNAMIC` will try that to iterate faster (rebuilding kernel and/or sd-image, dd to sd card, boot = slow; could try nixos-rebuild but not sure how to generate the initial configuration and easily rollback on boot failures)
