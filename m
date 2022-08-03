From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nvidia=5Fx11:_390.151_=E2=86=92_390.154,_470.12?= =?utf-8?q?9.06_=E2=86=92_470.141.03,_515.57_=E2=86=92_515.65.01?=
Date: Wed, 03 Aug 2022 09:45:31 +0000
Message-ID: <184980.c1203725753@nixpkgs.nixlore.dev>
In-Reply-To: <184980@nixpkgs.nixlore.dev>
References: <184980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184980#issuecomment-1203725753
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked those patches against the source code in the blob. They are all either already fixed through conftest, or the patch no longer applies cleanly, requiring an update before they would work.

The `5.19` patch specifically has been fixed through the `NV_DMA_RESV_ADD_FENCE_PRESENT` conftest.
