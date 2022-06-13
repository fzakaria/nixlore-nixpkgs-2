From: "SebastienWae" <SebastienWae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta fails to build (again), this time on kernel 5.18
Date: Mon, 13 Jun 2022 08:52:15 +0000
Message-ID: <177480.c1153652813@nixpkgs.nixlore.dev>
In-Reply-To: <177480@nixpkgs.nixlore.dev>
References: <177480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177480#issuecomment-1153652813
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an issue with the patch for 5.17.
Try replacing it with this one: https://github.com/archlinux/svntogit-community/blob/packages/broadcom-wl-dkms/trunk/012-linux517.patch
