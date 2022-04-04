From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 04 Apr 2022 19:22:51 +0000
Message-ID: <152113.c1087925916@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1087925916
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vskilet Here is a response from a support engineer at Blackmagic:

> in simple terms, we provide no support for the Linux version of the application as far as the configuration and building are concerned.
We rely on the system integrators / system builders, to design, test, troubleshoot and deploy Resolve and Resolve Studio on Linux.
NVIDIA GPUs with the Compute Capability version of 3.5 and later will work with NVIDIA drivers.
AMD GPUs may work but are not directly included in the support as configured in our disk image (CentOS) and we would not have guidance in that regard either.

>There is an excellent configuration guide for CentoOS provided by Seth Goldin here:
https://sethgoldin.github.io/install-davinci-resolve-centos/
which may serve as an additional information source for you.

>Otherwise, please refer to the specific release notes for any release posted on the website. A Linux release installer will have a PDF with some additional information (not directly hardware related)

My guess is NVIDIA is the only truly supported gpu for resolve on linux 😞
