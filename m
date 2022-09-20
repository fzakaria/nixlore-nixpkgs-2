From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Tue, 20 Sep 2022 16:41:10 +0000
Message-ID: <188187.c1252620154@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1252620154
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulkan [works](https://github.com/zaethan/CemuFlake/commit/61e65f1626b402e1b55bd280f4cf2f95bc9c7cc1) now (for me atleast) :)
I don't know why they are related, but I noticed some references to wxwidgets or gtk in some of the segfault traces. So I changed it to now use gtk3 and added the wrapGAppsHook.
