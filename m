From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.pkg: init at 5.3.0
Date: Fri, 02 Jul 2021 10:36:09 +0000
Message-ID: <128967.c872899432@nixpkgs.nixlore.dev>
In-Reply-To: <128967@nixpkgs.nixlore.dev>
References: <128967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128967#issuecomment-872899432
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to remove `@bitwarden/cli` to make allow the `generate.sh` script to continue. After doing this, it works, and we are able to build and run the `vercel/pkg`.
