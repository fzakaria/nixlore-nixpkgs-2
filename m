From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccal: init at 2.5.3
Date: Thu, 16 Feb 2023 15:02:13 +0000
Message-ID: <216604.c1433224895@nixpkgs.nixlore.dev>
In-Reply-To: <216604@nixpkgs.nixlore.dev>
References: <216604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216604#issuecomment-1433224895
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `ghostscript_headless` since it seems smaller than `ghostscript`. Also add `coreutils` since the script uses `dirname`.
