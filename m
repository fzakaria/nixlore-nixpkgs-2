From: "shiryel" <shiryel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Godot 4 Export Template
Date: Sun, 05 Mar 2023 05:21:59 +0000
Message-ID: <219635.c1454994063@nixpkgs.nixlore.dev>
In-Reply-To: <219635@nixpkgs.nixlore.dev>
References: <219635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219635#issuecomment-1454994063
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the type of template depends on the `platform` value, and it would be nice to have templates for platforms like JavaScript, Android, macOS, etc...

We could do something similar to how the `sconsFlags` is configured on godot_4 derivation, it would also allow the customization of the `arch` flag.
