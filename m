From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: Fix screen sharing with Chromium
Date: Sat, 21 Nov 2020 20:28:57 +0000
Message-ID: <104504.c731632502@nixpkgs.nixlore.dev>
In-Reply-To: <104504@nixpkgs.nixlore.dev>
References: <104504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104504#issuecomment-731632502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so given that:
1) Updating to 0.3.16 might take us a bit longer than expected
2) We can/should probably backport this to 20.09 (version 0.3.7 should have this problem too)
3) We can easily remove this patch when updating to 0.3.16

I'll go ahead and just merge this for now. I hope no one minds (but please let me know if you do).

Tomorrow I'll try to investigate if NixOS 20.09 is really affected by this issue too and if I can backport this PR.
I can also try to update to 0.3.16 tomorrow, no promises though (@jansol please let me know in case you want to give it a shot so that we don't duplicate the work).

**Update:**
1) Turns out this patch isn't required on NixOS 20.09 (but I only got the mouse cursor and a black background; could be due to the virtualization though)
2) @jansol has opened #104553 :)
