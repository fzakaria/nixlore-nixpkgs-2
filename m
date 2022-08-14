From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Sun, 14 Aug 2022 03:13:21 +0000
Message-ID: <185824.c1214275606@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1214275606
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally dropped the `node-packages` update, but that doesn't matter.

83519fe97684e52bac2a82c2457ed934bff2dfb0 fixes building `iosevka` and `ioseveka-comfy.comfy` (I only tested the comfy build, but all the others should work too), but it's not ready to merge yet (I need to clean up `node-packages`, add support for updating the dependency files to the update script, and most likely rework how I use the generated package). No matter the clean up changes I do make, though, the basic mechanism and fix is still the same -- so it shouldn't have any impact on if this builds or not.

@otavio @wentasah @toastal @romildo @t184256 @DamienCassou, please test and let me know if something goes awry.
