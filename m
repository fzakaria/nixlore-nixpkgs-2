From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Sun, 23 Jan 2022 08:44:30 +0000
Message-ID: <156270.c1019439671@nixpkgs.nixlore.dev>
In-Reply-To: <156270@nixpkgs.nixlore.dev>
References: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270#issuecomment-1019439671
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sounds like new versions of shim will require SBAT (though some verbiage seems to indicate that it might not be required until triggered by actually booting a SBAT-enabled kernel?): https://github.com/rhboot/shim/blob/main/SBAT.md
