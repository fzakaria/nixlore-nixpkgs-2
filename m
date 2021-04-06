From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Tue, 06 Apr 2021 04:51:10 +0000
Message-ID: <118616.c813819317@nixpkgs.nixlore.dev>
In-Reply-To: <118616@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-813819317
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the release notes:
> 
> > Linux: compatible with 3.10 - 5.11 kernels
> 
> Why did you bump it to 5.12?

This version includes some [fixes for 5.12](https://github.com/openzfs/zfs/pull/11639) and can be used with that kernel (though at the users own risk, as neither the kernel nor the openzfs release candidate are final yet).
