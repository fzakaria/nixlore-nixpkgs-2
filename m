From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 16 Sep 2022 16:47:37 +0000
Message-ID: <165188.c1249577078@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1249577078
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GoogleBot42 Yup, sync mode works -- however, on my laptop at least (Thinkpad X1), the laptop display is not detected / usable at all in this case -- I'm guessing because the iGPU is ignored entirely? I was hoping that reverse_prime would be able to do a dual monitor setup with the external monitor as primary, something that I can do in reverse (i.e., dual monitors with laptop as primary) with offload.

Is reverse_sync supposed to be able to do source->sink from nvidia->intel? Offloading seems to be able to the reverse.

Thanks!
