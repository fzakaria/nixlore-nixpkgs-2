From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 16:15:23 +0000
Message-ID: <256090.c1726019500@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1726019500
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the `exit 1` now. I'd assume that it should fail, too, but I simply looked at other instances for `system.checks` usage and found it in use there.
