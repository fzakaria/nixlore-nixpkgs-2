From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv-mobile: init at 4.6.0-16; deepin: use opencv-mobile
Date: Mon, 07 Aug 2023 02:36:29 +0000
Message-ID: <247327.c1667100003@nixpkgs.nixlore.dev>
In-Reply-To: <247327@nixpkgs.nixlore.dev>
References: <247327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247327#issuecomment-1667100003
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These CVEs both occur in the `wechat_qrcode` module, which belongs to [opencv_contrib](https://github.com/opencv/opencv_contrib)

opencv-mobile does not contain these modules, at least not affected by [CVE-2023-2618](https://nvd.nist.gov/vuln/detail/CVE-2023-2618)/[CVE-2023-2617](https://nvd.nist.gov/vuln/detail/CVE-2023-2617)
