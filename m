From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Thu, 17 Aug 2023 13:22:19 +0000
Message-ID: <249596.c1682279246@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682279246
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunate, because Intel seems to have deprecated Media SDK without leaving a migration path for owners of older CPUs. Looking at the [README](https://github.com/oneapi-src/oneVPL-intel-gpu), OneVPL isn't supported on CPUs older than 3 years.

[Media SDK's repo](https://github.com/Intel-Media-SDK/MediaSDK) also mentions something about a security issue...
