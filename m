From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen on AMD GPU during boot after changing to 23.05 release
Date: Thu, 15 Jun 2023 09:41:57 +0000
Message-ID: <237891.c1592715887@nixpkgs.nixlore.dev>
In-Reply-To: <237891@nixpkgs.nixlore.dev>
References: <237891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237891#issuecomment-1592715887
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also remove "amdgpu" from boot.initrd.kernelModules, since that's presumably referencing the same driver.

This part is wrong, it is not in fact the same driver, things are just confusingly named. Put it back.
