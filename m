From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: mark compatible with 5.12 kernel
Date: Fri, 30 Apr 2021 04:44:05 +0000
Message-ID: <121113.c829804882@nixpkgs.nixlore.dev>
In-Reply-To: <121113@nixpkgs.nixlore.dev>
References: <121113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121113#issuecomment-829804882
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was proposed before. Here is my opinion: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-813883657

> I'm strongly against this. We should at least uphold the upstream guarantees regarding supported kernel versions. While I don't think there have been reports of data loss, there were definitely some serious issues with unsupported kernels in the past, see e.g. @Atemu's report here https://github.com/danielfullmer/robotnix/issues/74

We should wait for upstream to explicitly mark it as compatible in  https://github.com/openzfs/zfs/blob/master/META
