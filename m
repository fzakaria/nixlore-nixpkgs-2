From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Wed, 17 Mar 2021 08:58:38 +0000
Message-ID: <98676.c800913751@nixpkgs.nixlore.dev>
In-Reply-To: <98676@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#issuecomment-800913751
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I just encountered the issue that this PR solved when I was using a bit old nixpkgs version. I now used this patch to fix the issue, thanks! However, I'm wondering why the permissions are still kept at `0600` instead of `0640`? I would have expected this patch to give read-access to `/etc/shadow` file for the group, what's the purpose of setting the group otherwise? So, probably I'm missing something and I'd like to understand. Thanks for help!
