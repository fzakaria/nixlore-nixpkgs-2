From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Use systemd-growfs for autoResize (Backport of #234877)
Date: Thu, 07 Sep 2023 01:15:16 +0000
Message-ID: <253597.c1709322468@nixpkgs.nixlore.dev>
In-Reply-To: <253597@nixpkgs.nixlore.dev>
References: <253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253597#issuecomment-1709322468
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it was only about ext2, I could see the point (though some folks are definitely using ext2 out there because very legacy installations, thankfully, I do not expect them to rely on autoresizing to work out of the box on recent NixOS).

Now, F2FS is a modern FS and being used on mobile/embedded platforms for example and autoresizing there is actually very used to go from golden image to "user image".

23.11 being months away, I am not in favor of backporting this.
