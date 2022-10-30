From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Sun, 30 Oct 2022 19:19:11 +0000
Message-ID: <198691.c1296331453@nixpkgs.nixlore.dev>
In-Reply-To: <198691@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#issuecomment-1296331453
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 
I don't see a reason against it. Setting `settings = {};` loads the default values for the declarative side, but `settings = null;` loads default values from the imperative side. I'll change it.
