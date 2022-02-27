From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bird2: permission denined on reload
Date: Sun, 27 Feb 2022 08:07:50 +0000
Message-ID: <162054.c1053334199@nixpkgs.nixlore.dev>
In-Reply-To: <162054@nixpkgs.nixlore.dev>
References: <162054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162054#issuecomment-1053334199
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding CAP_DAC_OVERRIDE to CapabilityBoundingSet, it reloads successfully. Guess we now know why it was there in the first place.
