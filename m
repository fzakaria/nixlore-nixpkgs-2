From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Explicitly require Polkit in the libvirtd module in the form of an assertion
Date: Thu, 03 Jun 2021 06:29:08 +0000
Message-ID: <94926.c853605145@nixpkgs.nixlore.dev>
In-Reply-To: <94926@nixpkgs.nixlore.dev>
References: <94926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94926#issuecomment-853605145
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's a fair point. However, in that case someone else would have to implement it (since I don't have enough motivation to work on this as I'm not even using libvirt at the moment). Although it would be possible to use this until someone else eventually decides to implement non-polkit-based auth.
