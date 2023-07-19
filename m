From: "amnore" <amnore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam client Asian fonts issue
Date: Wed, 19 Jul 2023 13:31:21 +0000
Message-ID: <178121.c1642091221@nixpkgs.nixlore.dev>
In-Reply-To: <178121@nixpkgs.nixlore.dev>
References: <178121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178121#issuecomment-1642091221
X-GitHub-Login: amnore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam seems to have issues with variable fonts (noto-fonts-cjk-sans is packaged as a vf in nixpkgs). I am able to make it display CJK characters correctly after applying this PR: https://github.com/NixOS/nixpkgs/pull/205641.
