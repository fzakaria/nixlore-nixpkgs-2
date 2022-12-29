From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.12.1 -> 1.13.1
Date: Thu, 29 Dec 2022 02:43:25 +0000
Message-ID: <207845.c1367036915@nixpkgs.nixlore.dev>
In-Reply-To: <207845@nixpkgs.nixlore.dev>
References: <207845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207845#issuecomment-1367036915
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `obs-studio-plugins.obs-backgroundremoval` build failure is reported upstream here:
> 
>     * [Build fail with onnxruntime 1.13 (git) royshil/obs-backgroundremoval#118](https://github.com/royshil/obs-backgroundremoval/issues/118)

Sadly project seems to be not maintained (at least currently since May), no release since 11/2021 also no response to contact-request like https://github.com/royshil/obs-backgroundremoval/issues/124. How do we proceed with it? e.g. use the latest commit (as unstable-version) and add the patch to nixpkgs?
