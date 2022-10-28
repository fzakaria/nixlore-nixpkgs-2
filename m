From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SuperMicro IPMI seems to be incompatible with NixOS installer's UEFI bootloader
Date: Fri, 28 Oct 2022 20:54:20 +0000
Message-ID: <191999.c1295457091@nixpkgs.nixlore.dev>
In-Reply-To: <191999@nixpkgs.nixlore.dev>
References: <191999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191999#issuecomment-1295457091
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue, and I've had the same issue before.
@mystica555  are you using IPMI to install NixOS? ie. Using the remote console part?

I've been sitting with this issue for 1-2 hours now, and remember it's something to do with the resolution set by the NixOS installer on UEFI (I am not 100% sure), which screws with the IPMI video, and it basically crashes the server.

Works 100% fine without UEFI.
