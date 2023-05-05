From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/98] staging-next 2023-05-02
Date: Fri, 05 May 2023 10:30:55 +0000
Message-ID: <229429.c1536054767@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429#issuecomment-1536054767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `notmuch` maintainers could look into its build regression?  @flokli @puckipedia

EDIT: logs differ by platform, apparently:
- x86_64-linux https://hydra.nixos.org/log/67n5cpzsij65gqf8sv6yfz1q023mv7sb-notmuch-0.37.drv
- aarch64-linux https://hydra.nixos.org/log/6qa6a5i49xvzddyppx4nsw4wxyv5x5bg-notmuch-0.37.drv
