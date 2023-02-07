From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 07 Feb 2023 22:43:32 +0000
Message-ID: <215158.r1288115742@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#pullrequestreview-1288115742
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I think it makes sense for nixpkgs to include just the VM, since that the part that needs to be compiled for each platform. The image is a binary blob that users can download separately. At the very least, I think they should be in separate packages so they VMs and images can be mixed and matched.

I agree, though I think it's rather important to have the sources as a separate package, not just ignored. 
I also agree that this should replace the Squeak package.
Looks good to me. Might want to CC SuperSandro to merge, though.

Reviewed-by: subterfugue <subterfugue@users.noreply.github.com>
