From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Tue, 18 Aug 2020 20:52:36 +0000
Message-ID: <94880.c675714369@nixpkgs.nixlore.dev>
In-Reply-To: <94880@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#issuecomment-675714369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sylvestre, I'm describing current status; I'm not aware of any changes planned around that.

[The only patch](https://github.com/NixOS/nixpkgs/blob/c8e727c78339db22941ae53c306dbefd2fc5335b/pkgs/applications/networking/mailreaders/thunderbird/no-buildconfig.patch) seems quite simple to me.  Its purpose is that the page would cause unnecessary runtime dependencies (e.g. on clang) due to the way they get discovered automatically by Nix.

Configure flags and the rest of "build recipe", in case they mattered: https://github.com/NixOS/nixpkgs/blob/c8e727c78339db22941ae53c306dbefd2fc5335b/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L207-L247
