From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Wed, 02 Jun 2021 11:12:19 +0000
Message-ID: <125363.c852938900@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-852938900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would need patching https://github.com/amezin/gnome-shell-extension-ddterm/blob/d94429261177523501a21d245bd44984bf97a1c5/com.github.amezin.ddterm#L5 to hardcode the GJS path.
