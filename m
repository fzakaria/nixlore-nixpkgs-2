From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 02 Apr 2023 15:00:26 +0000
Message-ID: <222536.c1493365930@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1493365930
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added preliminary support for multiple BSS definitions per radio. I decided to do this since it is impossible to do that manually using `extraConfig` and in order to prevent another breaking change in the future. It is working, but I'm still ironing out some details and thus I put this back into draft mode for now. I'll update here once finished.
