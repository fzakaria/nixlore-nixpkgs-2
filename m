From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Tue, 04 Oct 2022 12:52:31 +0000
Message-ID: <194208.c1266949199@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1266949199
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(_edit from @cdepillabout: this post is specifically for Haskell_)

No blockers per se, since we've been lacking the time to do the bigger jobs we have in mind this release cycle. A couple things that would be nice to have are #194391 and #190536 which should be no trouble to get done in time.

Additionally I want to bring attention to #184041, even though we *should not block* on it (since I can't guarantee it gets done in time and it's backportable): It would help if M1 users could test it and a careful review of the patch is still needed as well.

---

Edit: Turns out we do have one blocker which is adapting to the `libxcrypt` change in a satisfactory way (https://github.com/NixOS/nixpkgs/issues/196378). Should be of no concern to staging though.
