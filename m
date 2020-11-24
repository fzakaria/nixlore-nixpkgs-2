From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Tue, 24 Nov 2020 16:52:37 +0000
Message-ID: <98094.c733105315@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-733105315
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this can be closed for now. We changed the derivation name so people are less confused during rebuilds.  In the future we might be able to get rid of `systemdMinimal` but for now it's here to stay.
