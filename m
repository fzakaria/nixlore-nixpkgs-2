From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: init at 6.14.44-4r5870
Date: Tue, 18 May 2021 11:45:17 +0000
Message-ID: <122160.c843099911@nixpkgs.nixlore.dev>
In-Reply-To: <122160@nixpkgs.nixlore.dev>
References: <122160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122160#issuecomment-843099911
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `gtk-sharp-2_0.override { mono = mono6; }` doesn't currently build. I'm bisecting but I don't have high hopes for using our version instead of the bundled one.
