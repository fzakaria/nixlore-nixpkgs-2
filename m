From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_legacy470: 470.82.00 -> 470.86
Date: Fri, 12 Nov 2021 19:29:36 +0000
Message-ID: <145670.c967386880@nixpkgs.nixlore.dev>
In-Reply-To: <145670@nixpkgs.nixlore.dev>
References: <145670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145670#issuecomment-967386880
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth creating an update script based on https://raw.githubusercontent.com/aaronp24/nvidia-versions/master/nvidia-versions.txt ~ it looks like the `legacy_390` package received an update 2 months ago.

 In addition it looks like the `vulkan_beta` driver is quite out of date as well
* December 16th, 2020 - Windows 457.67, Linux 455.46.04
* November 2nd, 2021 - Windows 472.55, Linux 470.62.07
