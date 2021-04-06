From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Tue, 06 Apr 2021 07:10:58 +0000
Message-ID: <118616.c813883657@nixpkgs.nixlore.dev>
In-Reply-To: <118616@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-813883657
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version includes some [fixes for 5.12](https://github.com/openzfs/zfs/pull/11639) and can be used with that kernel (though at the users own risk, as neither the kernel nor the openzfs release candidate are final yet).

I'm strongly against this.  We should at least uphold the upstream guarantees regarding supported kernel versions. While I don't think there have been reports of data loss, there were definitely some serious issues with unsupported kernels in the past, see e.g. @Atemu's report here https://github.com/danielfullmer/robotnix/issues/74
