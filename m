From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: enable libxcrypt by default
Date: Fri, 26 Nov 2021 08:36:12 +0000
Message-ID: <147468.c979786234@nixpkgs.nixlore.dev>
In-Reply-To: <147468@nixpkgs.nixlore.dev>
References: <147468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147468#issuecomment-979786234
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this builds (atop 715f63411952c86c8f57ab9e3e3cb866a015b5f2) and, within a VM, login with a yescrypt hash is successful. I did not test anything else. The build does take a while, and I set `security.polkit.enable = false; services.udisks2.enable = false;` to minimize some large bits that needed rebuild.

I’m happy to run whatever tests though if someone suggests and wants to avoid building themselves.
