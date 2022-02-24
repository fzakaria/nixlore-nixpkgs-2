From: "SaintRyoh" <SaintRyoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AzureDataStudio Crashes when saving or opening files
Date: Thu, 24 Feb 2022 00:10:17 +0000
Message-ID: <159706.c1049351415@nixpkgs.nixlore.dev>
In-Reply-To: <159706@nixpkgs.nixlore.dev>
References: <159706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159706#issuecomment-1049351415
X-GitHub-Login: SaintRyoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv 
Thank you very much! I've been living with this bug for several months!
The workaround that you shared also worked for me, I only had to source my own copy of gschemas.compiled from the nix store.
`find /nix/store -type f -name gschemas.compiled -print -quit`

Being that this issue appears to be cause by elements outside the azuredatastudio derivation I'll close this issue.

Thanks again!
